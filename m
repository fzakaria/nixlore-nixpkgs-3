From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 25 Nov 2017 00:23:14 +0000
Message-ID: <31150.r78991624@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#pullrequestreview-78991624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
building
Building carnix (src/main.rs)
Running rustc --crate-name carnix src/main.rs --crate-type bin -C opt-level=3 --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -L native=/nix/store/0cwnr6pw98v78nhbqiz3w4l0bxhan40q-sqlite-3.21.0/lib -l sqlite3 --extern clap=/nix/store/07746iirh0cfajdv0b52b3y8rkbd07qc-rust_clap-2.27.1/lib/libclap-0d0f70b4fe.rlib --extern env_logger=/nix/store/ghbk1nhj0ljjv9fqp8vaw1qq9kk2nb9z-rust_env_logger-0.4.3/lib/libenv_logger-44fd8c2574.rlib --extern error_chain=/nix/store/i13g4aasx86723dlnccmrml7yznq44qc-rust_error-chain-0.11.0/lib/liberror_chain-e3c9b7a037.rlib --extern log=/nix/store/x37xz5rcs787yd0qjdpvvii0hhnmfln8-rust_log-0.3.8/lib/liblog-4ed683d9af.rlib --extern nom=/nix/store/rmqmzvxw5maj22mc7fzm00fpqrv1xrzj-rust_nom-3.2.1/lib/libnom-ab93402e0b.rlib --extern regex=/nix/store/0p09hjm0s9izqiq75wjykk2v1wdnxvqd-rust_regex-0.2.2/lib/libregex-179326db63.rlib --extern rusqlite=/nix/store/vy750w5j9i533blzbd49bxsnwqlpf08g-rust_rusqlite-0.12.0/lib/librusqlite-d9b4a7a10c.rlib --extern serde=/nix/store/l53klnhnp9wvslfsihcwjk0djrkl70nd-rust_serde-1.0.19/lib/libserde-64d6ac33f7.rlib --extern serde_derive=/nix/store/ahlmzkyivryicigg01k3mgyqi9sxjw1a-rust_serde_derive-1.0.19/lib/libserde_derive-67578e02e0.dylib --extern serde_json=/nix/store/vbs32l0jdrk4bw3jkq27319crb3q2428-rust_serde_json-1.0.5/lib/libserde_json-16c81cb81c.rlib --extern tempdir=/nix/store/94qx695adfrnvs7w798fxrydas9g29ny-rust_tempdir-0.3.5/lib/libtempdir-9342f90e62.rlib --extern toml=/nix/store/zwmzddxy9xllj5x8544khf3fg58bbczg-rust_toml-0.4.5/lib/libtoml-2735bf4a6a.rlib --cap-lints allow -L native=/nix/store/0cwnr6pw98v78nhbqiz3w4l0bxhan40q-sqlite-3.21.0/lib -l sqlite3 --color always
warning: redundant linker flag specified for library `sqlite3`

installing
post-installation fixup
stripping (with flags -S) in /nix/store/4iwpzs509fz0mv478isdy39m2975yh9i-rust_carnix-0.4.8/lib  /nix/store/4iwpzs509fz0mv478isdy39m2975yh9i-rust_carnix-0.4.8/bin
patching script interpreter paths in /nix/store/4iwpzs509fz0mv478isdy39m2975yh9i-rust_carnix-0.4.8
/nix/store/4iwpzs509fz0mv478isdy39m2975yh9i-rust_carnix-0.4.8
```
