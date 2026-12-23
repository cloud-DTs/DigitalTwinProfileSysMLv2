package DefaultTest {
    private import MetaModelDigitalTwin::*;
    #Component def CPSensor {
        #measureAttribute chargingPower {
            :>> dataType = AttributeDataType::DOUBLE;
        }
    }
    #Entity def ChargingPoint {
        #constAttribute maxChargingPower {
            :>> value default = "22.0";
            :>> dataType = AttributeDataType::DOUBLE;
        }
        #component sensor : CPSensor;
    }
    #Twin def ChargePark {
        #entity cp1 : ChargingPoint;
        #entity cp3 : ChargingPoint {
            :>> maxChargingPower {
                :>> value = "44.0";
            }
        }
        :>> hotDatabaseRetentionDays = 30;
        :>> coldDatabaseRetentionDays = 30;
    }
}
