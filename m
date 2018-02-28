From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi: 2017-07-18 -> 2018-02-17
Date: Wed, 28 Feb 2018 16:59:55 +0000
Message-ID: <36128.c369306875@nixpkgs.nixlore.dev>
In-Reply-To: <36128@nixpkgs.nixlore.dev>
References: <36128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36128#issuecomment-369306875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36128&attempt_id=366a8774-1fd0-4e63-b1b9-33f7b145ae34)

Partial log (click to expand)
```
  CC [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x_stats.o
  CC [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x_dcb.o
  CC [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x_sp.o
  CC [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x_vfpf.o
  CC [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x_sriov.o
  LD [M]  drivers/net/ethernet/broadcom/bnx2x/bnx2x.o
  CC [M]  drivers/net/ethernet/broadcom/bnxt/bnxt.o
building of ‘/nix/store/sf2ms0kqnd98c565r6mkk3a8i116jznv-linux-4.15.7.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/lbr5s5zbya86k2c15wl299dlclfs85pd-rtlwifi_new-2018-02-17.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5skdhacnfr3960xllkffc1hidacimdmd-rtlwifi_new-2018-02-17.drv’, ‘/nix/store/6pbgq0jac543y1pal6hlg896cx4akm3f-rtlwifi_new-2018-02-17.drv’, ‘/nix/store/lbr5s5zbya86k2c15wl299dlclfs85pd-rtlwifi_new-2018-02-17.drv’ failed
```
