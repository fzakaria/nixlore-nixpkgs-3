From: "fowlay" <fowlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfe fails to build
Date: Mon, 28 Dec 2015 15:42:19 +0000
Message-ID: <12001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12001
X-GitHub-Login: fowlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing 'xfe' failed for me, using a non-root Nix setup and the nixpgs-unstable channel.

The reason is that mesa-10.6.8 is no longer available as
ftp://ftp.freedesktop.org/pub/mesa/10.6.8/mesa-10.6.8.tar.xz
the correct URL is now
ftp://ftp.freedesktop.org/pub/mesa/older-versions/10.x/10.6.8/mesa-10.6.8.tar.xz.

Possibly this can be fixed in nixpkgs/pkgs/development/libraries/mesa/default.nix (I am too much of a Nix newbie to know for sure).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12001
