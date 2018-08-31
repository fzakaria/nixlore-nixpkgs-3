From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: add instructions for installation behind a proxy
Date: Fri, 31 Aug 2018 10:37:46 +0000
Message-ID: <45854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45854
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The instructions to install nixos behind a proxy were not clear.  While one could guess that setting http_proxy variables can get the install rolling, one could end up with an installed system where the proxy settings for the nix-daemon are not configured.

This commit updates the documentation with 

1. steps to install behind a proxy
2. configure the global proxy settings so that nix-daemon can access internet.
3. Pointers to use `nesting.clone` in case one has to use different proxy settings on different networks.

###### Things done
- [X] Documentation built and output reviewed in browser
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45854
base-commit: 297a82f3ebd75ab2278b15a81abb1941fc4a1cc5
