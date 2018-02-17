From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: fix random failures of privacy test
Date: Sat, 17 Feb 2018 17:13:57 +0000
Message-ID: <35079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35079
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was rebasing another PR and realized this test will randomly fail on the first try (when the kernel hasn't configured a temporary address yet).

###### Things done
- [x] Tested via nixos/tests/networking.nix
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35079
base-commit: ef5860db3ea9bcdc8e12ff06ccc5bbbd9a0dca68
