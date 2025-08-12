#!/bin/sh
#items=${items}"../../trace/msrc/stg_1_2.csv ../../trace/msrc/usr_0_5.csv    "
#items=${items}"../../trace/msrc/wdev_0.csv ../../trace/msrc/stg_0.csv   "
#items=${items}"../../trace/msrc/ts_0.csv  ../../trace/msrc/src2_0.csv "
#items=${items}"../../trace/msrc/mds_0.csv ../../trace/msrc/web_0.csv "

items=${items}"./trace/msrc/web1_pre.csv  "

# items=${items}"../../trace/msrc/stg_1.csv"
outDirs=( "64M" "32M" "128M")
# outDirs=("32M" "128M")
# outDirs="64M"
copys="statistic10.dat"

seds="67108864 33554432     134217728  "
# seds=" 33554432     134217728  "
# seds="67108864"
count=0
for sed in ${seds}
do
    rm -rf ${outDirs[${count}]} 
    mkdir ${outDirs[${count}]}
    sed -i "" "2d" page.parameters
    sed -i "" "2 i\ 
dram capacity = ${sed};  #the unit is B 128M 134217728 32M 33554432 64M 67108864
    " page.parameters
    # sed -i  "2c dram capacity = ${sed};  #the unit is B 128M 134217728 32M 33554432 64M 67108864" page.parameters
    for item in ${items}
    do
        out=`basename ${item}`
        ./ssd 2 ${item} ../Apriori/outDir/out.${out}
        
        
        for copy in ${copys}
        do
            cp ${copy} ${outDirs[${count}]}/${copy}.${out}
        done
    done

    count=${count}+1
done

