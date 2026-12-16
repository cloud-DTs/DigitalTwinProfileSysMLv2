package TwinExperiment {
    private import MetaModelDigitalTwin::*;

    #Component def ExperimentSensor {
        #measureAttribute temperature { :>> dataType = AttributeDataType::DOUBLE; }
        #measureAttribute imFederated { :>> dataType = AttributeDataType::STRING; }
    }

    #Entity def ExperimentEntity {
        #component sensor : ExperimentSensor;
        #constAttribute threshold {
            :>> value = "20.0";
            :>> dataType = AttributeDataType::DOUBLE;
        }
    }

    #Condition def ExperimentCondition {
        #strategyAction experimentStrategy :>> strategieActions {
            :>> name = "experimentStrategy";
            :>> strategyType = StrategyType::LAMBDA;
            :>> pathToCode = "/pipeline/code/twin_experiment/trigger";
            :>> external = false;
        }
    }

    #Twin def TwinA {
        #entity experimentEntity : ExperimentEntity;

        #condition experimentCondition : ExperimentCondition {
            :>> leftOperand = experimentEntity.sensor.temperature;
            :>> operator = ComparisonOperator::GREATER_THAN;
            :>> rightOperand = experimentEntity.threshold;
            :>> experimentStrategy {
                :>> feedback : LibAttributeFeedback {
                    :>> attributeTopic = experimentEntity.sensor.imFederated;
                    :>> customPayload default "\"false\"";
                }
            }
        }
    }

    #Twin def TwinB :> TwinA;

    #Twin def TwinC :> TwinA;
}