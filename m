From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesa: 13.0.4 -> 17.0.0
Date: Wed, 15 Feb 2017 23:55:36 +0000
Message-ID: <22854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22854
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a version bump we'll want to have for 17.03? I don't really know Mesa's versioning scheme.

I have briefly tested this (by running glmark2) with the new etnaviv driver on ARM and the vc4 driver on Aarch64. Obviously it should still be tested with drivers/hardware that people actually use ;)

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22854
base-commit: 477b507a4f1dbcc9700c686126c992450b6db6b1
