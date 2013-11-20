From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add a nix module for AMD Hybrid Graphics
Date: Wed, 20 Nov 2013 17:34:22 +0000
Message-ID: <1251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1251
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have a module to handle nvidia optimus and bumblebee. This is a similar service but for amd / intel hybrid graphics.

Adds `services.amdHybridGraphics.disable` to nixos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1251
base-commit: fa9284b941cfe0ff0002d6e641096df4e04f9ac1
