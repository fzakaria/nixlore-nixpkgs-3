From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20180214 -> 20180311
Date: Thu, 29 Mar 2018 19:57:19 +0000
Message-ID: <38068.c377353720@nixpkgs.nixlore.dev>
In-Reply-To: <38068@nixpkgs.nixlore.dev>
References: <38068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38068#issuecomment-377353720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38068&attempt_id=e30ae9f3-8476-42f2-9c9f-298c76b64b7c)

Attempted: papirus-icon-theme

Partial log (click to expand)
```

trying https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/archive/20180311.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   151    0   151    0     0    825      0 --:--:-- --:--:-- --:--:--   820
100 14.5M    0 14.5M    0     0  4978k      0 --:--:--  0:00:02 --:--:-- 7591k
unpacking source archive /private/tmp/nix-build-source.drv-0/20180311.tar.gz
fixed-output derivation produced path '/nix/store/nwv6vyarha5x90mpyykwc6vjival2j0a-source' with sha256 hash '05gg3ydc92k7fgbzdzzmx2wbp0wmv1yzjd2ca17kv6lv7s43vqq5' instead of the expected hash '11a6z07awq6cxv5wrwh87sj3czdc4r0w9r8883dgg8cmxpzsg3cd'
cannot build derivation '/nix/store/hh69nwfxxps0vv2s4ywwp1f4ym41r4f0-papirus-icon-theme-20180311.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hh69nwfxxps0vv2s4ywwp1f4ym41r4f0-papirus-icon-theme-20180311.drv' failed
```
