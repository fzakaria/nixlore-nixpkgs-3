From: "nonsequitur" <nonsequitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby docs: improve example
Date: Mon, 14 Aug 2017 08:11:08 +0000
Message-ID: <28254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28254
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Call `nix-build` with `--no-out-link` to avoid cluttering the source dir.
2. Re-add `patchShebangs`, since `buildCommand` doesn't imply a patch phase. (It was my fault to remove this in the first place, sorry!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28254
base-commit: eb9f427d4e23af7f7da051e640024bf99a72f343
