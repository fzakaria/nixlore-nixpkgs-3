From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 18:19:16 +0000
Message-ID: <45670.c418172741@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-418172741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=c9bd2f2a-aa22-470f-985f-0e578f9529b8)

Attempted: kubernetes

Partial log (click to expand)
```
Building Go cmd/dist using /nix/store/29gizw0x73zc6zwgpxsiqcgid7sq57wx-go-bootstrap/share/go.
# _/nix/store/mm8wbc2ybpzy7azlxylv3wsl0c65hj6k-go-1.11/share/go/src/cmd/dist
2018/09/03 13:02:02 Invalid GOARM value. Must be 5, 6, or 7.
builder for '/nix/store/w0i02n2imx2wgifv6nqmhbhgz07fvp24-go-1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/mwfnrw7y2cdqx46z4b5qkcyw81nd71wl-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqxmpdwxzk6z9pzgbz6r86j0cizdkycn-go-bindata-20151023-a0ff256.drv': 2 dependencies couldn't be built
100 23.6M    0 23.6M    0     0  4186k      0 --:--:--  0:00:05 --:--:-- 5586k
unpacking source archive /build/v1.11.2.tar.gz
cannot build derivation '/nix/store/ar0f473jpx7p8zbcnvmxpjk262nd645g-kubernetes-1.11.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ar0f473jpx7p8zbcnvmxpjk262nd645g-kubernetes-1.11.2.drv' failed
```
