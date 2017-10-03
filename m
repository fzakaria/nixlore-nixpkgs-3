From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify-client gives 404 on nixos-unstable
Date: Tue, 03 Oct 2017 08:55:06 +0000
Message-ID: <30051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30051
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The derivation tries to download `1.0.64.401.g9d720389-21` which doesn't exist anymore, giving a 404. nixpkgs/master seems to have the latest version that works.

### Steps to reproduce

Switch to the nixos-unstable channel, try to build spotify-client.

## Technical details

* System: 18.03pre116572.9824ca6975 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre117013.aebdc892d6"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30051
