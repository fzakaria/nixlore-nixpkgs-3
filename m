From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 12:21:16 +0000
Message-ID: <16017.c224878324@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224878324
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nox-review` again I got a couple remaining errors:

```
error: build of ‘/nix/store/6px75ggl5kws4h8bw95sriv2qq56cnqc-php-imagick-3.1.2.drv’, 
‘/nix/store/8vrrn5iz9yisayl78fzjk3rfq2c97n5h-php-memcached-2.2.0.drv’, 
‘/nix/store/jpr1y2kxbszdfw3cszmgkngjnkrrgc3x-go1.6-git-lfs-1.2.0.drv’,
‘/nix/store/yva3qm0ff8x4crds7ixq6mdsmhcdkg7q-packer-0.10.1.drv’, 
‘/nix/store/z3g6dq00c0i69ky2yv3qg877h7nxa49h-go1.6-ipfs-i20160112--7070b4d.drv’ failed
```
