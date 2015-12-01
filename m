From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pillow: fix for multiple outputs
Date: Tue, 01 Dec 2015 22:37:14 +0000
Message-ID: <11392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11392
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes http://hydra.nixos.org/build/28383869#tabs-summary which was caused by Pillow not picking up libjpeg.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11392
base-commit: 31ed92f65f4e117718dc5a963920fdf5f489a24f
