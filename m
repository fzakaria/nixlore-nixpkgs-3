From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos manual: Fix instruction for getting booted kernel confix
Date: Sun, 17 Aug 2014 06:22:57 +0000
Message-ID: <3637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3637
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos hasn't had a /run/booted-system/kernel-modules/config file since f95d214cfdf115b9444acc5ce8060a5b1b23ed77, and CONFIG_IKCONFIG_PROC is set for nix kernels, so replaced the manual reference with a reference to /proc/config.gz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3637
base-commit: 6ebe4a6a523bbab3388453ac119ab08e295a7e06
