From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: make listen addresses configurable
Date: Sat, 15 Jul 2017 13:40:06 +0000
Message-ID: <27403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27403
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#27287 

###### Things done

- [x] Tested via one or more NixOS test (nixos/tests/nginx.nix)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Figure out what `forceSSL` should do with more than one port configured.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27403
base-commit: 78fc7269be11dbe85921a5d40ff9d526cdf7ea6e
