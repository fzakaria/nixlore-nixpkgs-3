From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos-option: Support -I option
Date: Sat, 20 Dec 2014 19:35:12 +0000
Message-ID: <5416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5416
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives the ability to set the configuration file or the NIX_PATH from the command line.  This patch is forwarding the `-I` argument with its argument to the nix-instantiate calls made by nixos-option.

This patch is based on top of pull request #5405 and #5415, and fix the issue #2877.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5416
base-commit: eff240d9d949857b0174d0db88b2f027dba5a552
