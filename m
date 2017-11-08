From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All bzip2 src URLs are 404
Date: Wed, 08 Nov 2017 15:31:36 +0000
Message-ID: <31396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31396
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
All the urls for bzip2 package 404.


### Steps to reproduce
wget any of them; for example, this is the new URL for one of them
http://ftp.suse.com/pub/people/sbrabec/bzip2/old/tarballs/bzip2-1.0.6.0.1.tar.gz

Note the `old` path. Alternatively garbage collect fully (if it will let you; grab a fresh box) and try to build anything.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
Affects both master and 17.09, any nix system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31396
