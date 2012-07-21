From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remove helpers from pythonPackages
Date: Sat, 21 Jul 2012 23:03:26 +0000
Message-ID: <69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if `nix-env -iA pythonPackages` would install all python packages. Therefore it would be great to remove fetchgit, fetchsvn, stdenv, buildPythonPackages and other helpers from the attribute set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69
