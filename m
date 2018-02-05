From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/38] Switch to Nix 2.0
Date: Mon, 05 Feb 2018 19:08:28 +0000
Message-ID: <34636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully we can switch to Nix 2.0 for NixOS 18.03. Nix 2.0 should be released in the next few weeks. This PR makes 2.0 the default (by temporarily pointing `nix` to `nixUnstable`) and updates `nixos-install` to work with it. It also adds a command `nixos-enter` that factors out the functionality of `nixos-install --chroot`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34636
base-commit: ac3b53707c7edf238b297ba4ce3799cecf2ee72d
