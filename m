From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Thu, 27 Jul 2017 14:33:41 +0000
Message-ID: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#27380 

###### Things done

- [x] Test via nixos/tests/networking.nix (added a specific test)
- [x] Add proper error handling
- [x] Handle route options
- [x] Document changes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27688
base-commit: 7f87513e9059a7a69ad59a89631f119c3ee5ece9
