From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: set nixos in nixPath
Date: Sun, 23 Sep 2018 05:17:38 +0000
Message-ID: <47206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47206
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes using the nixos channel work out of the box with the new
Nix commands. For example:

$ nix run nixos.firefox -c firefox

Fixes #46536

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47206
base-commit: f753852e11d72c05cb74d1058ea8b7f6d5dd4748
