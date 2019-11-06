From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xvfb-run: update and clean up
Date: Wed, 06 Nov 2019 16:36:54 +0000
Message-ID: <72906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72906
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that our package has no version. It is fetched from some weird arch repo.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/xvfb-run/default.nix

The official source is now: https://salsa.debian.org/xorg-team/xserver/xorg-server/tree/debian-unstable/debian/local

debian packages it in the package xvfb, so it's version is used in other distros like Alpine and Gentoo. We should do that too!

https://packages.debian.org/sid/xvfb
https://packages.debian.org/sid/amd64/xvfb/filelist
https://repology.org/project/xvfb-run/versions

The package has no maintainer. Feel free to grab it!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72906
