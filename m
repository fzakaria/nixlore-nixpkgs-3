From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 07 Sep 2018 18:35:29 +0000
Message-ID: <45950.c419528480@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-419528480
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some more fixes:

- gdm: needed a patch to make udev install dir configurable
- seahorse: requires meson, didn't figure out pkcs11 support
- gucharmap: patch is upstream
- gnome-system-monitor: cleanup
- evolution-data-server: complained about libcanberra and pcre (haven't tested build yet, webkitgtk was blocking)
