From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180613 -> 0.0.20180620
Date: Sun, 24 Jun 2018 18:27:41 +0000
Message-ID: <42438.c399776963@nixpkgs.nixlore.dev>
In-Reply-To: <42438@nixpkgs.nixlore.dev>
References: <42438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42438#issuecomment-399776963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42438&attempt_id=b7c7d3b1-6651-4e37-87e7-ec1a6ae1afb0)

Attempted: wireguard-tools

The following builds were skipped because they don't evaluate on x86_64-darwin: linuxPackages.wireguard

Partial log (click to expand)
```
cannot build derivation '/nix/store/af3mqm1l528w7b1a1wbsfbkvl3cfhfa4-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/va91vfmkmj61llyi5vikd7xn3m94aa45-wireguard-go-0.0.20180613.drv': 2 dependencies couldn't be built

trying https://git.zx2c4.com/WireGuard/snapshot/WireGuard-0.0.20180620.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  264k    0  264k    0     0  74489      0 --:--:--  0:00:03 --:--:-- 74469
unpacking source archive /private/tmp/nix-build-source.drv-0/WireGuard-0.0.20180620.tar.xz
cannot build derivation '/nix/store/5ivz8wmhrp5dlalphsjh0kan3g6gjlqb-wireguard-tools-0.0.20180620.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5ivz8wmhrp5dlalphsjh0kan3g6gjlqb-wireguard-tools-0.0.20180620.drv' failed
```
