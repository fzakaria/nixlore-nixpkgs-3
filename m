From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes cargo-edit
Date: Thu, 31 May 2018 09:01:55 +0000
Message-ID: <39348.c393464590@nixpkgs.nixlore.dev>
In-Reply-To: <39348@nixpkgs.nixlore.dev>
References: <39348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39348#issuecomment-393464590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39348&attempt_id=e6a34d08-ae0b-48c2-a69d-b7c0c1707ed3)

Attempted: cargo-edit

Partial log (click to expand)
```
cannot build derivation '/nix/store/jf7mqp5slb29w9ddnzrcr9whzyl6ik24-rust_serde_urlencoded-0.5.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/l97mfywfhmhkdz65n3ggyqh6v67via9a-rust_tokio-core-0.1.8.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/98mr6rwlpm559lv016vnbkmyvnxdcn26-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/f3cgq83mp430rq3kxxsd9m6rxczlbvzh-rust_tokio-proto-0.1.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/a1cfkzpf6cplisxad3601npravxa2gvn-rust_tokio-tls-0.1.3.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/amnv2c7n114yrgm6i3bi8q0j5i7bnh23-rust_hyper-0.11.1.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/dgls37015djddrqfvxdbzk586gzqhh42-rust_hyper-tls-0.1.2.drv': 38 dependencies couldn't be built
cannot build derivation '/nix/store/mjpihc6z1z5fmjiflf487myskx57rlmn-rust_reqwest-0.7.1.drv': 52 dependencies couldn't be built
cannot build derivation '/nix/store/2ris4xw92v81l9pikrxbiqla8if95iqz-cargo-edit-0.2.0.drv': 75 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2ris4xw92v81l9pikrxbiqla8if95iqz-cargo-edit-0.2.0.drv' failed
```
