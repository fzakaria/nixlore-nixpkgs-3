From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS icon missing in GNOME 3 applications menu
Date: Sun, 02 Sep 2018 14:08:24 +0000
Message-ID: <31199.c417933421@nixpkgs.nixlore.dev>
In-Reply-To: <31199@nixpkgs.nixlore.dev>
References: <31199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31199#issuecomment-417933421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that QGIS does not install a desktop file. We would need to copy what Arch is doing:

https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/qgis&id=118f28ad41a686a4067848438aeeff08edda397e#n90
