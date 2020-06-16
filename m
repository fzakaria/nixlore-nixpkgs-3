From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config.mathematical: add lasem to rpath
Date: Tue, 16 Jun 2020 21:47:45 +0000
Message-ID: <87832.c645029111@nixpkgs.nixlore.dev>
In-Reply-To: <87832@nixpkgs.nixlore.dev>
References: <87832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87832#issuecomment-645029111
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks but i was mostly interested in getting rid of a dangling symlink

this PR increases the closure size of `asciidoctor`
from `337247856` to `343880800`

though it seems like with the closing of RFC 0064 ReST is the preferred format making this less of a concern

`nixpkgs-review` result:

  3 packages failed to build:
- deepin.dde-file-manager

- deepin.startdde

- rabbitvcs

  99 packages built:
- adapta-gtk-theme

- almanah

- asciidoctor

- atom

- atom-beta

- awesome

- bat-extras.batgrep

- btrbk

- calls

- cantata

- chrome-gnome-shell

- cinnamon.cinnamon-control-center

- clementine

- clementineUnfree

- deja-dup

- dropbox-cli

- elementary-planner

- empathy

- enlightenment.enlightenment

- esh

- evolution-data-server (evolution_data_server)

- far2l

- feedreader

- folks

- gfbgraph

- gnome-multi-writer

- gnome-online-accounts

- gnome-photos

- gnome-recipes

- gnome2.gvfs

- gnome3.bijiben

- gnome3.cheese

- gnome3.evolution

- gnome3.file-roller

- gnome3.geary

- gnome3.gnome-applets

- gnome3.gnome-books

- gnome3.gnome-boxes

- gnome3.gnome-calendar

- gnome3.gnome-contacts

- gnome3.gnome-control-center

- gnome3.gnome-disk-utility

- gnome3.gnome-documents

- gnome3.gnome-flashback

- gnome3.gnome-initial-setup

- gnome3.gnome-maps

- gnome3.gnome-music

- gnome3.gnome-online-miners

- gnome3.gnome-panel

- gnome3.gnome-session

- gnome3.gnome-shell

- gnome3.gnome-software

- gnome3.gnome-terminal

- gnome3.gnome-todo

- gnome3.gnome-tweak-tool

- gnome3.gnome-user-share

- gnome3.grilo-plugins

- gnome3.gvfs

- gnome3.libgdata

- gnome3.libzapojit

- gnome3.nautilus

- gnome3.nautilus-python

- gnome3.pomodoro

- gnome3.shotwell

- gnome3.totem

- gnome3.tracker-miners

- gnomeExtensions.gsconnect

- hal-flash

- libblockdev

- libndctl

- mate.mate-utils

- newsboat

- pantheon.elementary-calendar

- pantheon.elementary-greeter

- pantheon.elementary-session-settings

- pantheon.extra-elementary-contracts

- pantheon.wingpanel-indicator-datetime

- pantheon.wingpanel-with-indicators

- pmdk

- psensor

- rapid-photo-downloader

- ripgrep

- ripgrep-all

- spaceFM

- styx

- udiskie

- udisks

- usermount

- vifm-full

- weechat

- weechat-unwrapped

- wsjtx

- xfce.gigolo

- xfce.gvfs

- xfce.thunar (xfce.thunar-bare)

- xfce.thunar-archive-plugin

- xfce.thunar-dropbox-plugin

- xfce.xfdesktop

- xmonad_log_applet (xmonad_log_applet_gnome3)
