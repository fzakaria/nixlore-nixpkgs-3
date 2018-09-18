From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R modules confuses nativeBuildInputs with buildInputs
Date: Tue, 18 Sep 2018 09:14:43 +0000
Message-ID: <46819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many r modules have libraries in there `nativeBuildInputs` while build dependencies are in `buildInputs`.
It should be the other way around.

### Steps to reproduce

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L232
and https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L392

cc @peti @knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46819
