From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: add 'lib' to module template
Date: Mon, 17 Nov 2014 16:15:26 +0000
Message-ID: <5016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5016
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual says modules have the following signature:
 { config, lib, pkgs, ... }:

But our generated configuration.nix file lacks the 'lib' part. Add it.

---

I'm not sure if the lack of 'lib' is intentional or not. Hence the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5016
base-commit: a7ea8bea2614d602cb2f30188534e100b9f36e65
