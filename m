From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: init at 1.0.1
Date: Sun, 28 Oct 2018 18:18:14 +0000
Message-ID: <49353.c433728582@nixpkgs.nixlore.dev>
In-Reply-To: <49353@nixpkgs.nixlore.dev>
References: <49353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49353#issuecomment-433728582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49353&attempt_id=3268c59a-c00b-4cfa-a5fd-7aed3ff059fd)

Attempted: nixdoc

Partial log (click to expand)
```
Running rustc --crate-name nixdoc src/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -L native=/nix/store/vxvhnmrgb54ld1lrw261cy173jyy02c1-rust_backtrace-sys-0.1.24/lib/backtrace-sys.out -l static=backtrace --extern failure=/nix/store/z1pa1ydkijikw6akzs6k4pi6r08yvk9i-rust_failure-0.1.3/lib/libfailure-e8bec5c242.rlib --extern rnix=/nix/store/v6nys1wfn2bw7qiqngcc1kkmnc9cis85-rust_rnix-0.4.1/lib/librnix-44636a2f86.rlib --extern structopt=/nix/store/lks6lg1nfb334bb90zjs143xc87v3v54-rust_structopt-0.2.12/lib/libstructopt-6cdd5a2706.rlib --extern xml=/nix/store/mh0z8a36nfkd64ngpwgz8mpld0ipqmv9-rust_xml-rs-0.8.0/lib/libxml-50e7b84675.rlib --cap-lints allow -L native=/nix/store/vxvhnmrgb54ld1lrw261cy173jyy02c1-rust_backtrace-sys-0.1.24/lib/backtrace-sys.out -l static=backtrace --color always
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1
shrinking /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1/bin/nixdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1/lib  /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1/bin
patching script interpreter paths in /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1
checking for references to /build in /nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1...
/nix/store/cq440dq9h8h45bd3s51s4b5p53y2j2x4-nixdoc-1.0.1
```
