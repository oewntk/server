#!/bin/bash
# 06/09/2023


# C O L O R S

source define_colors.sh

# F U N C

function confirm()
{
	local title="$1"
	local message="$2"
	local proceed="$3"

	echo "${title}"
	echo -n "${message} "
	read -n 1 -r
	echo
	if ! [[ $REPLY =~ ^[Yy]$ ]]; then
		return 2
	fi
	echo "${proceed}"
	return 0
}

