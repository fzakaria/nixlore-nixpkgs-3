From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 15:08:23 +0000
Message-ID: <36121.c369268639@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369268639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=3c38b690-8e87-4f66-aca6-724d77a18f4f)

Partial log (click to expand)
```
shrinking /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/bin/test_bitcoin-qt
shrinking /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/bin/test_bitcoin
shrinking /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/lib  /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0/bin 
patching script interpreter paths in /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0
checking for references to /tmp/nix-build-bitcoin-0.16.0.drv-0 in /nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0...
postPatchMkspecs
/nix/store/5sz9s7147sj5ksrj0hbz6w0b3lzc1bv7-bitcoin-0.16.0
```
