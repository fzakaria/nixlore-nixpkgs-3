From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: init at 0.3.1
Date: Tue, 03 Apr 2018 08:14:02 +0000
Message-ID: <38225.c378166714@nixpkgs.nixlore.dev>
In-Reply-To: <38225@nixpkgs.nixlore.dev>
References: <38225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38225#issuecomment-378166714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38225&attempt_id=d3f0d3c9-d69e-4d73-a31d-c757c7becf9d)

Attempted: click

Partial log (click to expand)
```
cannot build derivation '/nix/store/jd5sxbq7sa5x6xzrchkypp2q87drplry-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9qa50x766wwvaxxvd10nk1p4xviidfi2-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/qvjhfy22hgqk2lg6r3mk5ym84vj7s9h8-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/142y4gkx972zvpp0gqxhcwq9rqf7ad21-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/i55qyd3liqs7yqq0fhr94y6vk02r4jib-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/j2qmwqmgifin75d0z8wdl1968jr1s9h5-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/w7y9d8gq23lfxb4qd2yfkhc8k0z54hma-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/f9bhmhsydhzffx5dv1p31j5a30j355si-click-0.3.1-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bhnh035zayvknjka36wrqcvciyls1i5s-click-0.3.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bhnh035zayvknjka36wrqcvciyls1i5s-click-0.3.1.drv' failed
```
