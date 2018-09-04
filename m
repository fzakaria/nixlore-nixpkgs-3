From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Tue, 04 Sep 2018 10:03:46 +0000
Message-ID: <44978.c418311930@nixpkgs.nixlore.dev>
In-Reply-To: <44978@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#issuecomment-418311930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44978&attempt_id=5f1fa496-821e-423f-9e61-8ed16e1adc7a)

Attempted: cargo-download

Partial log (click to expand)
```
configuring
building
Building cargo_download (src/main.rs)
Running rustc --crate-name cargo_download src/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -L native=/nix/store/zizmwrdgq1qplr7yqynwi1j71b649anq-rust_miniz-sys-0.1.10/lib/miniz-sys.out -l framework=CoreFoundation -l framework=Security -l static=miniz --extern ansi_term=/nix/store/r8h6i8db2wi0ndz760cy43xdfmpnmwzy-rust_ansi_term-0.9.0/lib/libansi_term-3b418bf8e2.rlib --extern clap=/nix/store/6bviw2cjdg1bdcmzif6x9rir8kn3vj5q-rust_clap-2.32.0/lib/libclap-16cc62ea49.rlib --extern conv=/nix/store/mlwnjd6m4zd1s2p92n0mcgxvpapjfs6g-rust_conv-0.3.3/lib/libconv-68a4c7cbd4.rlib --extern derive_error=/nix/store/ph6p4phdih3vcvasg1g4kiaycclm1s0p-rust_derive-error-0.0.3/lib/libderive_error-e590d4d043.dylib --extern exitcode=/nix/store/hivcxf931g0a7inbyya6wmrrcfbp1gwa-rust_exitcode-1.1.2/lib/libexitcode-97efdf7751.rlib --extern flate2=/nix/store/1cq2n9vxqz01j9xslgq9srbd8mvnv9nh-rust_flate2-0.2.20/lib/libflate2-d93e97d6f5.rlib --extern isatty=/nix/store/0m20pbg7lz0di9jflgxb568x5p7lcbdh-rust_isatty-0.1.8/lib/libisatty-246a278aea.rlib --extern itertools=/nix/store/qrfy2bb9n07qsrgsz6p5vqg3zlp5g9hc-rust_itertools-0.6.5/lib/libitertools-dc1fc1b2c2.rlib --extern lazy_static=/nix/store/gqfg45f4c5b1dkgi9b15pm01rnpxpmmq-rust_lazy_static-0.2.11/lib/liblazy_static-b161637761.rlib --extern log=/nix/store/vadjpyqhxqg9xn7w1c2bg22d7h3a8jcm-rust_log-0.3.9/lib/liblog-4578398e6a.rlib --extern maplit=/nix/store/ks36dgl3smpmw4s58fx3qbr4qz5sz3gr-rust_maplit-0.1.6/lib/libmaplit-c2c4a9db69.rlib --extern reqwest=/nix/store/lmkp7wpf5kpirjk779s2y81707llsnmf-rust_reqwest-0.8.6/lib/libreqwest-c0ed5fc5b0.rlib --extern semver=/nix/store/sk3gdmkcrzdvqiri6wm5j3vy0fv830g8-rust_semver-0.9.0/lib/libsemver-796001ebc3.rlib --extern serde_json=/nix/store/ljxrsck28wpwnv7r838hhm5jzi21abaw-rust_serde_json-1.0.24/lib/libserde_json-e04edd2352.rlib --extern slog=/nix/store/bxl78vxyi7skpxxanklngnn5m6qkizdp-rust_slog-1.7.1/lib/libslog-ae2c60979f.rlib --extern slog_envlogger=/nix/store/34sbfknkb2zanhhzrqmr9i4skmqm83yl-rust_slog-envlogger-0.5.0/lib/libslog_envlogger-0764403d63.rlib --extern slog_stdlog=/nix/store/l7hkb9y3f4h7si55gh69frac120g0d56-rust_slog-stdlog-1.1.0/lib/libslog_stdlog-38c94023a3.rlib --extern slog_stream=/nix/store/mcpdzj0j6mcqp84n6dcs3yn3y21bdpv6-rust_slog-stream-1.2.1/lib/libslog_stream-1306cf4508.rlib --extern tar=/nix/store/mbw411f42kksz7cj0hpwh2lm07l2qlqp-rust_tar-0.4.16/lib/libtar-98b766acc5.rlib --extern time=/nix/store/c3m9z9agxb0a6rp5iijx8r10c15c6fc7-rust_time-0.1.40/lib/libtime-fed4edec4f.rlib --cap-lints allow -L native=/nix/store/zizmwrdgq1qplr7yqynwi1j71b649anq-rust_miniz-sys-0.1.10/lib/miniz-sys.out -l framework=CoreFoundation -l framework=Security -l static=miniz --color always
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wz3lxddndxa0idmrdx3b4xggpa93a5r-rust_cargo-download-0.1.1/lib  /nix/store/1wz3lxddndxa0idmrdx3b4xggpa93a5r-rust_cargo-download-0.1.1/bin
patching script interpreter paths in /nix/store/1wz3lxddndxa0idmrdx3b4xggpa93a5r-rust_cargo-download-0.1.1
/nix/store/1wz3lxddndxa0idmrdx3b4xggpa93a5r-rust_cargo-download-0.1.1
```
