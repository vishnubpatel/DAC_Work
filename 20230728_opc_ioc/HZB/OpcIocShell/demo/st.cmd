dbLoadDatabase "../dbd/opcDev.dbd"
opc_registerRecordDeviceDriver pdbbase

# OPC server Softing.OPCToolboxDemo_ServerDA.1 has instance ID 1
# OPC server Softing.OPCToolboxDemo_ServerDA.1 has class id (CLSID) {2E565242-B238-11D3-842D-0008C779D775}
#opcSetServer("1","opcda:///Softing.OPCToolboxDemo_ServerDA.1/{2E565242-B238-11D3-842D-0008C779D775}")
opcSetServer("1","opcda://175.24.10.170/Gateway/{00E25490-40B4-4E6A-A888-E658D65BBAEF}")

# OpcGroup#1 has instance ID 1
# OpcGroup#1 has update rate of 2000 milliseconds
# OpcGroup#1 is connected to server instance with ID 1
opcSetGroup("11","OpcGroup#1","2000", "1")

# OpcGroup#2 has instance ID 2
# OpcGroup#2 has update rate of 1000 milliseconds
# OpcGroup#2 is connected to server instance with ID 1
opcSetGroup("12","OpcGroup#2","1000", "1")

# OpcGroup#2 has instance ID 3
# OpcGroup#2 has update rate of 200 milliseconds
# OpcGroup#2 is connected to server instance with ID 1
opcSetGroup("13","OpcGroup#2","200", "1")

dbLoadRecords("./SST_CRYO_FSGateway.db")
#dbLoadRecords("./DemoRecord2.db")

iocInit()
# let there always be a line after iocInit()