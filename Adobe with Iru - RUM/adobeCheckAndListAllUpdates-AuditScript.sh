#!/bin/zsh

##########################################################################################
# 
# adobeCheckAndListAllUpdates-AuditScript
#
# This script is designed to use an already-deployed copy of the Adobe Remote Update 
# Manager (or RUM) to check for any available updates for Adobe software. If any are found
# the script will exit "1" to trigger a remediation script (such as to run the updates) 
# and additionally will display the list of updates in the output
# https://helpx.adobe.com/business/enterprise/deploy-apps-updates/adobe-remote-update-manager/rum-overview-setup.html
#
# Change History
#
# 2026.12.23    -   v1.0    -   Daz Wallace  -   Initial version
# 
##########################################################################################

####################################### Variables ########################################

# This should be the full path to the Adobe Remote Update Manager Binary.
# If deployed through an Adobe App package, this will be in the default location of
# /usr/local/bin/RemoteUpdateManager
# e.g "/usr/local/bin/RemoteUpdateManager"
PathToAdobeRUM="/usr/local/bin/RemoteUpdateManager"

######################################## Script ##########################################


if [ -e "${PathToAdobeRUM}" ]; then
	/bin/echo "Adobe RUM found at ${PathToAdobeRUM}"
	checkForUpdates=$("${PathToAdobeRUM}" --action=list)
	numberOfUpdates=$(/bin/echo "${checkForUpdates}" | /usr/bin/grep -c "Following Updates are applicable on the system")
	if [[ "${numberOfUpdates}" != 0 ]]; then
		/bin/echo "Adobe Updates found:"
		updatesMessageStart="Following Updates are applicable on the system :"
		updatesMessageEnd="**************************************************"
		updatesList="$(/bin/echo "${checkForUpdates}" | /usr/bin/awk -v start="${updatesMessageStart}" -v end="${updatesMessageEnd}" '
		index($0, end) { inBlock=0 }
		inBlock
		index($0, start) { inBlock=1 }
	' | /usr/bin/sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e '/^$/d')"
		/bin/echo "${updatesList}"
		/bin/echo "Triggering remediation"
		exit 1
	else
		/bin/echo "No Adobe Updates found"
		exit 0 
else
	/bin/echo "ERROR 2: Adobe RUM NOT found at ${PathToAdobeRUM}"
	exit 2
fi
	