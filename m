From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zram: make zstd the default
Date: Sat, 16 May 2020 02:07:35 +0000
Message-ID: <87917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87917
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was made the default in https://github.com/NixOS/nixpkgs/pull/52991 and reverted in https://github.com/NixOS/nixpkgs/pull/56856 because the default kernel at the time (4.14) didn't support `zstd`.

cc @danbst @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87917
base-commit: 82263944a73ed7526e623bac9be69a811e335c86
