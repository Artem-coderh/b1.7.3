# This is a example launcher script

# For example this launch fabric version of game but this easy to change
CP=$(find libs -name '*.jar' -type f | xargs | tr ' ' ';')
MODCP=$(find fabric_libs -name '*.jar' -type f | xargs | tr ' ' ';')
JAVA=""

$JAVA/java.exe \
-Xms1400M -Xmx1400M \
-Xss1M -XX:+UnlockExperimentalVMOptions -XX:+UseShenandoahGC -XX:ShenandoahGCMode=iu -XX:+AlwaysPreTouch -XX:HeapDumpPath=MojangTricksIntelDriversForPerformance_javaw.exe_minecraft.exe.heapdump -XX:-UseBASE64Intrinsics \
-Djava.library.path=`pwd`/libs/bin -Dorg.lwjgl.system.allocator=system -DFabricMcEmu=net.minecraft.client.main.Main \
-cp "$CP;$MODCP;client.jar" net.fabricmc.loader.impl.launch.knot.KnotClient --username Artem_coderh --gameDir `pwd` --assetsDir `pwd`/assets --assetIndex 1.18 --version 1.18.2 --accessToken 0 --width 800 --height 600