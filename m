From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: 2.7.4 -> 3.0.0
Date: Sun, 01 Apr 2018 15:13:35 +0000
Message-ID: <38275.c377793470@nixpkgs.nixlore.dev>
In-Reply-To: <38275@nixpkgs.nixlore.dev>
References: <38275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38275#issuecomment-377793470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38275&attempt_id=c9b07260-6c9f-41ae-b24d-ffbe53214f2a)

Attempted: libamqpcpp

Partial log (click to expand)
```
ln -r -s -f /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0 /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib/libamqpcpp.so
ln -r -s -f /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib/libamqpcpp.a.3.0.0 /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib/libamqpcpp.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0
shrinking /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0/lib
patching script interpreter paths in /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0
checking for references to /build in /nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0...
/nix/store/rywwhvixw52ibvd03hzw2gkmpa1k4pic-libamqpcpp-3.0.0
```
