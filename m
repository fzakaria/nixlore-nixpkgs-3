From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes cargo-edit
Date: Thu, 17 May 2018 03:09:44 +0000
Message-ID: <39348.c389730794@nixpkgs.nixlore.dev>
In-Reply-To: <39348@nixpkgs.nixlore.dev>
References: <39348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39348#issuecomment-389730794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39348&attempt_id=8be578fb-df64-4f56-bb3f-aa7bcdcf1e90)

Attempted: cargo-edit

Partial log (click to expand)
```
cannot build derivation '/nix/store/b86ahc9kn0pawdlipasypiakh3hqaimf-rust_serde_urlencoded-0.5.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fvikljysrja6m498ig108gcc9j4nykaf-rust_tokio-core-0.1.8.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/0hcqsnq5riakgjk24kz2mdyl3dy2swaj-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/0rzxi5glx14758dyv09v19027kbszjbp-rust_tokio-proto-0.1.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/7cb1jyi0farwynmw59bbj1g3nljvb96m-rust_tokio-tls-0.1.3.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/37rsgk9rbgfn7kiz6bk5q92yll1nggf5-rust_hyper-0.11.1.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/6n2d22qwd6gcqsqq6wlf1d0b7aw6r187-rust_hyper-tls-0.1.2.drv': 38 dependencies couldn't be built
cannot build derivation '/nix/store/4sbh09x6dn4wbk09y5hgisfz95mkxym3-rust_reqwest-0.7.1.drv': 52 dependencies couldn't be built
cannot build derivation '/nix/store/6ywp8rpplbdj6rkmadkqw5ljkdywq9yp-cargo-edit-0.2.0.drv': 75 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6ywp8rpplbdj6rkmadkqw5ljkdywq9yp-cargo-edit-0.2.0.drv' failed
```
