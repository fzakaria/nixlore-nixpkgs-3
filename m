From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pypy broken
Date: Thu, 30 Jan 2014 12:55:05 +0000
Message-ID: <1634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1634
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pypy doesn't build on x86_64-linux: http://hydra.nixos.org/build/8608734

And on x86_64-darwin: http://hydra.nixos.org/build/8600462

On i686-linux, Pypy builds but not setuptools: http://hydra.nixos.org/build/8600027

This means that almost all of pypyPackages doesn't build either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1634
