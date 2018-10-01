From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Add hardened test kernel
Date: Mon, 01 Oct 2018 22:24:50 +0000
Message-ID: <47570.c426084549@nixpkgs.nixlore.dev>
In-Reply-To: <47570@nixpkgs.nixlore.dev>
References: <47570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47570#issuecomment-426084549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47570&attempt_id=89959ae0-a4b3-4185-b6c4-2e111705ad4c)

Attempted: linux_testing_hardened

Partial log (click to expand)
```
  CC      drivers/media/tuners/fc2580.mod.o
  CC      drivers/media/tuners/it913x.mod.o
  CC      drivers/media/tuners/m88rs6000t.mod.o
  CC      drivers/media/tuners/max2165.mod.o
  CC      drivers/media/tuners/mc44s803.mod.o
  CC      drivers/media/tuners/mt2060.mod.o
  CC      drivers/media/tuners/mt2063.mod.o
  CC      drivers/media/tuners/mt20xx.mod.o
building of '/nix/store/3jrvgd3ix56rkng1507dhnb3s2yfv5wr-linux-4.19-rc6.drv' timed out after 1800 seconds
error: build of '/nix/store/3jrvgd3ix56rkng1507dhnb3s2yfv5wr-linux-4.19-rc6.drv' failed
```
