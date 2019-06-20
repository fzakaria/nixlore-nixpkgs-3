From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: try fixing darwin build by upstream patch
Date: Thu, 20 Jun 2019 07:04:05 +0000
Message-ID: <63555.c503904104@nixpkgs.nixlore.dev>
In-Reply-To: <63555@nixpkgs.nixlore.dev>
References: <63555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63555#issuecomment-503904104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one was simply
> building of '/nix/store/0j6jmi6yrnly95vpcmqrnv7qlj00bb8s-llvm-5.0.2.drv' timed out after 3600 seconds

... as a consequence of having almost no binaries from the broken Hydra.
