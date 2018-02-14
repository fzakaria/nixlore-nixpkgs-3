From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Wed, 14 Feb 2018 02:32:33 +0000
Message-ID: <34791.c365476481@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#issuecomment-365476481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34791&attempt_id=b51e62ec-5ca4-44ad-a1f5-3780e67f1284)

Partial log (click to expand)
```
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/dm.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/hw.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/led.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/mac.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/phy.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/rf.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/sw.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192cu/table.o
building of ‘/nix/store/ap7p0i32zmdirrxj68nwh3spbb31i9vk-linux-4.9.81.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/ap7p0i32zmdirrxj68nwh3spbb31i9vk-linux-4.9.81.drv’ failed
```
