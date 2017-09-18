From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Mon, 18 Sep 2017 01:21:05 +0000
Message-ID: <29392.c330108352@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-330108352
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finished fixing the meson build for the rest of the apps except for epiphany gnome-shell and gnome-tweak-tool, which depend on webkitgtk unconditionally (directly or via gnome-online-accounts). Will let build it overnight.

I also had some troubles with totem, which requires a debian specific [pycompile script](https://packages.debian.org/source/sid/python-defaults), for now I am skipping the python compilation.
