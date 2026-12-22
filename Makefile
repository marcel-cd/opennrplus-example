# SPDX-FileCopyrightText: Copyright 2026 Marcel Graber <marcel.graber@gmail.com>
# SPDX-License-Identifier: Apache-2.0
#
# example — a node app, made from the example, in a repository of its own.
# Build, update file, flash, monitor, simulator: the rules every node app
# shares, OpenNR+'s apps/app.mk. `make help`.
#
# OpenNR+ at ONRP_REF: the first make fetches it into the setup folder.
# To work on OpenNR+ too, a clone of your own: ONRP_ROOT := <path> in
# .makelocal.

ONRP_REF := gateway/0.4.0
ONRP_URL := https://github.com/marcel-cd/opennrplus.git

-include .makelocal
# The network's settings: the app's own file (CONF=<name> takes OpenNR+'s
# firmware/conf/<name>.conf instead).
CONF ?= conf/example.conf
ONRP_ROOT ?= $(or $(ONRP_SDK_DIR),$(HOME)/.opennrplus)/opennrplus/$(ONRP_REF)

include $(ONRP_ROOT)/apps/app.mk

$(ONRP_ROOT)/apps/app.mk:
	@echo "OpenNR+ $(ONRP_REF) from $(ONRP_URL) into $(ONRP_ROOT)"
	@mkdir -p $(ONRP_ROOT)
	@cd $(ONRP_ROOT) && git init -q && git fetch -q --depth 1 $(ONRP_URL) $(ONRP_REF) && \
		git checkout -q FETCH_HEAD
