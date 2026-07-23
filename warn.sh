#!/bin/sh

export NEWT_COLORS='root=,red:window=,red:border=red,red:shadow=,red:title=white,red:textbox=white,red:button=,red'

command -v whiptail || {
	printf "\n"
	printf "  \033[1;31mERR\033[0m: Whiptail not found!\n"
	printf "\n"

	exit 1
}

if whiptail --title "WARNING" \
	--yesno "${1:-Continue?}" \
	--fb \
	--yes-button ' NO ' \
	--no-button '  YES  ' \
	10 50; then

	printf "\n"
	printf "  \033[1;31mEXITED\033[0m\n"
	printf "\n"

	exit 1

fi
