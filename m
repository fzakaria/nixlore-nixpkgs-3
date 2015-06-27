From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vultr: init at 0.1.2
Date: Sat, 27 Jun 2015 21:30:05 +0000
Message-ID: <8532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8532
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python API for the vultr VPS provider. Vulltr is very similar to digital ocean in terms of pricing, plans, etc, but what sets them apart is that they allow you to upload custom ISOs, meaning that it's really easy to install NixOS, as [this guide](https://www.vultr.com/docs/install-nixos-on-vultr) from their website shows.

Package has been built and tested off of the nixos-unstable branch. Building on master requires pypy recompilation which takes forever and causes Travis to timeout.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8532
base-commit: 4b836fb680116ad5fa85ea2bb43ffeff3be4ec53
