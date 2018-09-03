From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.0 -> 1.5.1
Date: Mon, 03 Sep 2018 18:26:16 +0000
Message-ID: <45968.c418173597@nixpkgs.nixlore.dev>
In-Reply-To: <45968@nixpkgs.nixlore.dev>
References: <45968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45968#issuecomment-418173597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45968&attempt_id=3d517754-68a3-4c0c-9519-512bbcf0889d)

Attempted: gitea

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
Building Go cmd/dist using /nix/store/29gizw0x73zc6zwgpxsiqcgid7sq57wx-go-bootstrap/share/go.
# _/nix/store/mm8wbc2ybpzy7azlxylv3wsl0c65hj6k-go-1.11/share/go/src/cmd/dist
2018/09/03 17:58:28 Invalid GOARM value. Must be 5, 6, or 7.
builder for '/nix/store/w0i02n2imx2wgifv6nqmhbhgz07fvp24-go-1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/mwfnrw7y2cdqx46z4b5qkcyw81nd71wl-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fwmhia60610xnmqk9pg9qg0vf5w4s6va-gitea-1.5.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/fwmhia60610xnmqk9pg9qg0vf5w4s6va-gitea-1.5.1.drv' failed
```
