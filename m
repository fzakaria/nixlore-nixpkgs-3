From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ARM changes for the Jetson TK1 (and other multiplatform boards)
Date: Thu, 07 May 2015 09:29:12 +0000
Message-ID: <7740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7740
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These add the platform for hardfloat-capable ARMv7 boards that can boot with the `multi_v7_defconfig` kernel configuration. This can successfully build and boot on the nVIDIA Jetson TK1, apart from the boot script generator which I'm still working on.

Even though this touches the kernel stuff this didn't cause any recompiles on x86.

cc @viric @ambrop72 @Jookia (hopefully I won't break your setups :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7740
base-commit: 074c4a7f789449f6212b6e5c5ead26969809e534
