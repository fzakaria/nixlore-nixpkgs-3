From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 10:35:15 +0000
Message-ID: <39894.c386253665@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386253665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=7aa14b94-b527-4c97-b3d2-0624a6e1b959)

Attempted: docker

Partial log (click to expand)
```
cannot build derivation '/nix/store/87p1ds7argakcs9w4vczn4kqp1yk1hsm-top.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ifm9gn6wc3c2ijchl2w8nj1qy3skyz8w-sysctl.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/57xv470zpq0aq31wvjbi1bh08smfyac3-procps-compat.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cmr965wk1hsg4x253glhlvi35psb7kaa-go-1.10.2.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/yfgxiqmxr77azfymsd5y0kjin8cpkcc9-go-1.9.5.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/dmxalxb3g0agvk36qxg3jl238zixzwcw-parallel-20180422.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xhshj0g1rmwgmyz2562rf6zi7rrjmr38-govers-20150109-3b5f175.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/08hjsnzvr9prsgxh6glv38z33v5hsfw7-go-md2man-1.0.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gz5mpmjizgw4yracqvqylipva61472qh-docker-18.03.1-ce.drv': 9 dependencies couldn't be built
error: build of '/nix/store/gz5mpmjizgw4yracqvqylipva61472qh-docker-18.03.1-ce.drv' failed
```
