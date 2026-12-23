#!/bin/zsh

##########################################################################################
# 
# adobeListAllUpdates
#
# This script is designed to use an already-deployed copy of the Adobe Remote Update 
# Manager (or RUM) to check for and list all available updates for Adobe software.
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
	"${PathToAdobeRUM}" --action=list
else
	/bin/echo "ERROR 2: Adobe RUM NOT found at ${PathToAdobeRUM}"
	exit 2
fi
	