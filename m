From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: correct propagation of NIX_BUILD_CORES
Date: Thu, 12 Apr 2018 22:44:04 +0000
Message-ID: <38869.c380966759@nixpkgs.nixlore.dev>
In-Reply-To: <38869@nixpkgs.nixlore.dev>
References: <38869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38869#issuecomment-380966759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38869&attempt_id=c6ec14ac-b86d-49cb-a906-30006ab93b51)

Attempted: rustc

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/faqa7mm1i55kf6yvi5xqy1lz4139sm23-rustc-1.25.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/faqa7mm1i55kf6yvi5xqy1lz4139sm23-rustc-1.25.0.drv' failed
```
