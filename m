From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convmv: 2.04 -> 2.05
Date: Wed, 28 Mar 2018 15:17:58 +0000
Message-ID: <38005.c376924877@nixpkgs.nixlore.dev>
In-Reply-To: <38005@nixpkgs.nixlore.dev>
References: <38005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38005#issuecomment-376924877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38005&attempt_id=1371a7ce-6eb3-4b51-aab7-07449058534a)

Attempted: convmv

Partial log (click to expand)
```
mkdir -p /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05/bin/
cp convmv.1.gz /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05/share/man/man1/
install -m 755 convmv /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05
gzipping man pages under /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05/bin
patching script interpreter paths in /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05
checking for references to /tmp/nix-build-convmv-2.05.drv-0 in /nix/store/m6nrjfc07fmfrb5bgqa47r4rqg3m33bm-convmv-2.05...
```
