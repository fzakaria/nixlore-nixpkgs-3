From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable tests for aarch64
Date: Mon, 16 Apr 2018 12:38:29 +0000
Message-ID: <39000.c381584770@nixpkgs.nixlore.dev>
In-Reply-To: <39000@nixpkgs.nixlore.dev>
References: <39000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39000#issuecomment-381584770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39000&attempt_id=0198a204-2864-4bbc-926a-da3e465fad21)

Attempted: rustc

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/87v62806vy0ahlhfqn6ypn8iq1h65qzl-rustc-1.25.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/87v62806vy0ahlhfqn6ypn8iq1h65qzl-rustc-1.25.0.drv' failed
```
