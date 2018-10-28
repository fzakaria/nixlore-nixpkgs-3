From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sun, 28 Oct 2018 11:40:44 +0000
Message-ID: <49331.c433697434@nixpkgs.nixlore.dev>
In-Reply-To: <49331@nixpkgs.nixlore.dev>
References: <49331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49331#issuecomment-433697434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49331&attempt_id=ab54d83c-db1f-44d1-bae9-4fcf012cde16)

Attempted: pijul

Partial log (click to expand)
```
Running rustc --crate-name env_logger src/lib.rs --crate-type lib -C opt-level=3 -C codegen-units=1 -C metadata=72a90d6809 -C extra-filename=-72a90d6809 --cfg feature="regex" --cfg feature="default" --cfg feature="default" --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern log=/nix/store/2847msvd83xpzy3c1zf1d77hdcbj7n88-rust_log-0.3.8/lib/liblog-a9505141d2.rlib --extern regex=/nix/store/j9lagay1i3zr90v35l3xlwwv0q59bfqk-rust_regex-0.2.2/lib/libregex-db298b5f49.rlib --extern regex=/nix/store/j9lagay1i3zr90v35l3xlwwv0q59bfqk-rust_regex-0.2.2/lib/libregex-db298b5f49.rlib --cap-lints allow --color always
installing
ls: cannot access 'target/bin': No such file or directory
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8sbwscl6bgqx14brk3ncc17dwlmp9qq-rust_env_logger-0.4.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8sbwscl6bgqx14brk3ncc17dwlmp9qq-rust_env_logger-0.4.3/lib
patching script interpreter paths in /nix/store/i8sbwscl6bgqx14brk3ncc17dwlmp9qq-rust_env_logger-0.4.3
checking for references to /build in /nix/store/i8sbwscl6bgqx14brk3ncc17dwlmp9qq-rust_env_logger-0.4.3...
/nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0
```
