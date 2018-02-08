From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should INSTALL_BASE be used instead of PREFIX for buildPerlPackage?
Date: Thu, 08 Feb 2018 12:51:55 +0000
Message-ID: <34735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with the perl ecosystem but as far as I can tell, things that have a Makefile.PL use MakeMaker, and the documentation says INSTALL_BASE is the more "PREFIX" of the two?:
http://search.cpan.org/~bingos/ExtUtils-MakeMaker-7.30/lib/ExtUtils/MakeMaker.pm#INSTALL_BASE

https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/perl-modules/generic/builder.sh#L28

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34735
