From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: write cargo config to temporary file instead of source dir
Date: Mon, 26 Nov 2018 17:00:05 +0000
Message-ID: <51028.c441715439@nixpkgs.nixlore.dev>
In-Reply-To: <51028@nixpkgs.nixlore.dev>
References: <51028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51028#issuecomment-441715439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51028&attempt_id=acbe33f9-8858-440e-9db6-36023cc0953d)

Attempted: fd

Partial log (click to expand)
```
cannot build derivation '/nix/store/kvihld40wj79li1kmf7dq8wjdig8ik2x-docbook2X-0.8.8.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/af54z0kwggvwsfcxhvnv0cwgbjrz4ykn-apple-framework-Security.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dm0k9xlb50pj15bk5x9gyhgs7w3792ya-git-2.19.1.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/sv89ydx8axccrcp48mcwpqx56yd7774g-libgit2-0.26.8.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5i65wj4b20dq7cz1449jq03a6j6djadv-rustc-bootstrap-1.29.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/68jb9jp8rzdm96881l27wkkz121pl68g-cargo-bootstrap-1.29.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/awxnkzy6ls7ki8s7n12bw1qf15hkc9lw-rustc-1.30.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/pn1d764lcjqmyy6hjick36yawify5pd3-cargo-1.30.0.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/z8acgv73hfap909cxi4i12ydya4xf664-fd-7.2.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/z8acgv73hfap909cxi4i12ydya4xf664-fd-7.2.0.drv' failed
```
