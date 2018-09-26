From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Backport the noti package to 18.09
Date: Wed, 26 Sep 2018 16:26:50 +0000
Message-ID: <47396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47396
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry-picks the package `noti` from master to 18.09. I'm doing this because Home Manager is having a [`noti` module](https://github.com/rycee/home-manager/blob/master/modules/programs/noti.nix) in its master branch and I would like to keep the HM master branch compatible with Nixpkgs 18.09 as long as possible to reduce the amount of maintenance I have to do.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47396
base-commit: e06de91855b6e5f237e2ff32db8c585c31ab85a6
