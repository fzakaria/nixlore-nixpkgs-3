From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Wed, 13 Jun 2018 17:49:51 +0000
Message-ID: <41889.c397026827@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-397026827
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [Hydra logs](https://hydra.nixos.org/job/nixpkgs/trunk/linuxPackages.openafs.aarch64-linux/all) this never built on aarch64, although upstream seems to support ARM.

Please mark the package as broken on aarch64: `meta.broken = stdenv.isAarch64;`
