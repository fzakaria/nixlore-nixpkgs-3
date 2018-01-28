From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sun, 28 Jan 2018 20:34:55 +0000
Message-ID: <34363.r92064720@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#pullrequestreview-92064720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34363)

Partial log (click to expand)
```
cannot build derivation '/nix/store/81id9xzrj1gx54smwcyx1g08fqd7yb4m-rust_syn-0.11.11.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6pvm5bmqkyw5zf0x2c8c73pkaggmhbrg-rust_tempdir-0.3.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m0iliq3gfckgd8bycywizxygf2xhj7zz-rust_thread_local-0.3.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/25793q0cfilclqw4dnyl6vniaril7f4a-rust_error-chain-0.11.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/73ia5k6fig5fz13n635py6p758kblgh1-rust_regex-0.2.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/nslwkl7vdjvskyrivmbfhd0id6pjyla6-rust_serde_derive_internals-0.17.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zgl68mb8ggga9nmvpfzq8cx1fkpgni9f-rust_env_logger-0.4.3.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/64jzkqc99l0di6zi9k3s84zzdgb957wb-rust_serde_derive-1.0.21.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3bh14aal3rsdxx9211mklja3sgz6jbcn-rust_carnix-0.6.4.drv': 48 dependencies couldn't be built
error: build of '/nix/store/3bh14aal3rsdxx9211mklja3sgz6jbcn-rust_carnix-0.6.4.drv' failed
```
