From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 02:58:46 +0000
Message-ID: <38028.c377105174@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377105174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38028&attempt_id=1f64da98-8e8c-49ad-9882-7d44d88e1e08)

Attempted: frescobaldi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0
gzipping man pages under /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with
command strip and flags -S) in /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0/lib  /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0/bin 
patching script interpreter paths in /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0
checking for references to /tmp/nix-build-frescobaldi-3.0.0.drv-0 in /nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0...
wrapping `/nix/store/9p28nhvmcng9v2wk1lnjcnjviinqmkvz-frescobaldi-3.0.0/bin/frescobaldi'...
postPatchMkspecs
```
