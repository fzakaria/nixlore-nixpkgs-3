From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sat, 31 Mar 2018 19:13:00 +0000
Message-ID: <38218.c377716287@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377716287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38218&attempt_id=538773a1-4315-4005-a29b-348dbb7c6b2a)

Attempted: monero, monero-gui

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rz4f7p65fnm1694xkxxl60hnsj6mc09y-monero-gui-2018-03-30
shrinking /nix/store/rz4f7p65fnm1694xkxxl60hnsj6mc09y-monero-gui-2018-03-30/bin/monero-wallet-gui
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rz4f7p65fnm1694xkxxl60hnsj6mc09y-monero-gui-2018-03-30/bin
patching script interpreter paths in /nix/store/rz4f7p65fnm1694xkxxl60hnsj6mc09y-monero-gui-2018-03-30
checking for references to /build in /nix/store/rz4f7p65fnm1694xkxxl60hnsj6mc09y-monero-gui-2018-03-30...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```
