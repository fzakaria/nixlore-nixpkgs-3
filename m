From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.42 -> 1.43
Date: Mon, 03 Sep 2018 20:45:03 +0000
Message-ID: <46009.c418190620@nixpkgs.nixlore.dev>
In-Reply-To: <46009@nixpkgs.nixlore.dev>
References: <46009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46009#issuecomment-418190620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46009&attempt_id=667adc69-2603-4700-99c2-2440cf545ca3)

Attempted: rclone

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
Building Go cmd/dist using /nix/store/29gizw0x73zc6zwgpxsiqcgid7sq57wx-go-bootstrap/share/go.
# _/nix/store/mm8wbc2ybpzy7azlxylv3wsl0c65hj6k-go-1.11/share/go/src/cmd/dist
2018/09/03 20:45:02 Invalid GOARM value. Must be 5, 6, or 7.
builder for '/nix/store/w0i02n2imx2wgifv6nqmhbhgz07fvp24-go-1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/mwfnrw7y2cdqx46z4b5qkcyw81nd71wl-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j02d173lph7kwg2fb6fvyn7w9mjdqvaq-rclone-1.43.drv': 2 dependencies couldn't be built
error: build of '/nix/store/j02d173lph7kwg2fb6fvyn7w9mjdqvaq-rclone-1.43.drv' failed
```
