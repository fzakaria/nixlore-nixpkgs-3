From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add elfutils dev packages for libdw (and others)
Date: Wed, 22 Nov 2017 15:16:15 +0000
Message-ID: <31940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31940
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'd like to have libdw dev package to build an other tool but I find out that it is not available.

There is a elfutils package already (``nixpkgs/pkgs/development/tools/misc/elfutils/default.nix``) but it do not provides .h files.

It would be interesting to provide several dev packages for each libs provided by elfutils, but I don't know how to do this. Any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31940
