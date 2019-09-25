From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsStable: don't throw with incompatible kernels
Date: Wed, 25 Sep 2019 07:38:48 +0000
Message-ID: <69400.c534895117@nixpkgs.nixlore.dev>
In-Reply-To: <69400@nixpkgs.nixlore.dev>
References: <69400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69400#issuecomment-534895117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used/enabled zfs. To reproduce it should be enough to remove zfs configuration, and set   `boot.kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest;` on a recent nixos-unstable (as long as linux_latest stands for linux 5.3)
