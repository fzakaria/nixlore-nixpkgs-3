From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.1.1 -> 1.1.2
Date: Tue, 07 Aug 2018 15:09:22 +0000
Message-ID: <44609.c411090965@nixpkgs.nixlore.dev>
In-Reply-To: <44609@nixpkgs.nixlore.dev>
References: <44609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44609#issuecomment-411090965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44609&attempt_id=c7274759-9eee-4778-9cb3-7c7e25683b13)

Attempted: dwm-status

Partial log (click to expand)
```
cannot build derivation '/nix/store/gm7ab3c3papxywgm33rcbmbq02qrmfif-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/lcxaqc9008aamrckmkxicrhr96jif3y7-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/4s4cry9pc45vzbf1rw1am18463q52fc3-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/hijshsr4c71bgwqcysjgqilp52p5fink-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/mp0j0v865k6zdpwc3qsrf9fq9p5zpppw-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/ppilysskkmw255s6g99djlv0kaddaimx-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/vzmk755k5qp3gp652ifnbpka8wi08xr4-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/xrhi165rc08a9n7b670kkf4k7dp3p3n2-dwm-status-1.1.2-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i767a7npfd8zhr8mkpjklpz15h728wih-dwm-status-1.1.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/i767a7npfd8zhr8mkpjklpz15h728wih-dwm-status-1.1.2.drv' failed
```
