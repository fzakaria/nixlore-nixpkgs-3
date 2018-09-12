From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 12 Sep 2018 08:04:24 +0000
Message-ID: <45950.c420552300@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-420552300
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some updates and a fix to build geary with the new webkitgtk.

Evolution tries to install things in evolution-data-server now, coming from this place: https://gitlab.gnome.org/GNOME/evolution/blob/master/src/modules/alarm-notify/CMakeLists.txt#L1. Doesn't seem to be configurable, so we'll probably need to do some patching.
