From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [aarch64] The sd-image-aarch64 FAT32 partition does not pass `fsck`
Date: Tue, 27 Nov 2018 22:33:39 +0000
Message-ID: <51150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51150
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Long log here:

 * https://logs.nix.samueldr.com/nixos/2018-11-27#1543351343-1543357884;

It has been reported as broken not only on the download image, but from a nix-built image by two separate users (@tilpner and @timclassic), while the pre-built image has been seen as broken by @bennofs and I.

cc @dezgeg.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51150
