From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6 -> 0.7
Date: Thu, 19 Apr 2018 17:03:48 +0000
Message-ID: <39003.c382809700@nixpkgs.nixlore.dev>
In-Reply-To: <39003@nixpkgs.nixlore.dev>
References: <39003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39003#issuecomment-382809700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39003&attempt_id=a364c006-e1dd-4beb-80dc-1171914f5c11)

Attempted: carnix

Partial log (click to expand)
```
Building carnix (src/main.rs)
Running rustc --crate-name carnix src/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -L native=/nix/store/iyvs8jz75cchjd7v511656k3dhqlarf9-sqlite-3.22.0/lib -l sqlite3 --extern clap=/nix/store/xbr097nkj799cz011qzd3zn67siw498j-rust_clap-2.31.2/lib/libclap-93b27c1e83.rlib --extern env_logger=/nix/store/ykfy4v9da23j602b45jc3na6zrxbz891-rust_env_logger-0.5.7/lib/libenv_logger-d5a2a2f50a.rlib --extern error_chain=/nix/store/xizylh16cglgbs1c4wc2jsaispyn831p-rust_error-chain-0.11.0/lib/liberror_chain-9edf4fc64c.rlib --extern itertools=/nix/store/5plvm3y8sw2zqzlzsanyavxxn5jbf5lf-rust_itertools-0.7.8/lib/libitertools-7bbf32d486.rlib --extern log=/nix/store/r0hgi523a7avigv04k97w8fg0l1h10q5-rust_log-0.4.1/lib/liblog-d690254ac7.rlib --extern nom=/nix/store/6s8vy9f8cvaapw34drvz8g7a2qqkz1k2-rust_nom-3.2.1/lib/libnom-737c32097a.rlib --extern regex=/nix/store/y1qlxr4g6ybyczq3rq6ncd43px946k7l-rust_regex-0.2.10/lib/libregex-626d6b5dce.rlib --extern rusqlite=/nix/store/v2cs6bx0i3kwl13cflfwjkyhdr33zv5v-rust_rusqlite-0.13.0/lib/librusqlite-c104bca35d.rlib --extern serde=/nix/store/36ly2i538dlj1wz3c42i2v6d0l8irjbd-rust_serde-1.0.38/lib/libserde-d1dd023aa4.rlib --extern serde_derive=/nix/store/wz6xa7xplf7jwfzy44my5qyj1gmv2h1w-rust_serde_derive-1.0.38/lib/libserde_derive-ec8d328432.dylib --extern serde_json=/nix/store/k4ag483gc31aa61wayky9zps0n3vf13i-rust_serde_json-1.0.14/lib/libserde_json-94c8e22b41.rlib --extern tempdir=/nix/store/rv4lny6fps7xdjsxi2ncipyl9z5gaw3n-rust_tempdir-0.3.7/lib/libtempdir-5e8cf65370.rlib --extern toml=/nix/store/9190a37287lp6g5ibkyydq8k7hlwbffr-rust_toml-0.4.6/lib/libtoml-320b2ff11c.rlib --cap-lints allow -L native=/nix/store/iyvs8jz75cchjd7v511656k3dhqlarf9-sqlite-3.22.0/lib -l sqlite3 --color always
warning: redundant linker flag specified for library `sqlite3`

installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka4zibx9hby46g5dpzs29ypm45k0fxi7-rust_carnix-0.7.2/lib  /nix/store/ka4zibx9hby46g5dpzs29ypm45k0fxi7-rust_carnix-0.7.2/bin
patching script interpreter paths in /nix/store/ka4zibx9hby46g5dpzs29ypm45k0fxi7-rust_carnix-0.7.2
/nix/store/ka4zibx9hby46g5dpzs29ypm45k0fxi7-rust_carnix-0.7.2
```
