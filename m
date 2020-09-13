From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi controller: mongod crashes immediately (Raspberry Pi; aarch64)
Date: Sun, 13 Sep 2020 05:10:57 +0000
Message-ID: <75133.c691615089@nixpkgs.nixlore.dev>
In-Reply-To: <75133@nixpkgs.nixlore.dev>
References: <75133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75133#issuecomment-691615089
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I am a victim of https://github.com/NixOS/nixpkgs/issues/82455 (rpi boots but the screen freezes). There is now also https://github.com/NixOS/nixpkgs/issues/97064. I will explore pinning the kernel using `boot.kernelPackages = pkgs.linuxPackages_X_XX`.
