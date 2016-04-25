From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biber is broken
Date: Mon, 25 Apr 2016 17:55:42 +0000
Message-ID: <14986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14986
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`biber` doesn't build now on NixOS because it doesn't install anything to `$docdev` output. Looks like `buildPerlPackage` [expects](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/default.nix) that all packages should install something to it. I'm not familiar with Perl ecosystem at all -- how should this be fixed?

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14986
