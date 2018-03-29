From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgringotts: 1.1.2 -> 1.2.1
Date: Thu, 29 Mar 2018 22:31:44 +0000
Message-ID: <38082.c377392508@nixpkgs.nixlore.dev>
In-Reply-To: <38082@nixpkgs.nixlore.dev>
References: <38082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38082#issuecomment-377392508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38082&attempt_id=d261d136-6c63-4f2c-9d05-b403bf3e38fa)

Attempted: libgringotts

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libgringotts-1.2.1'
make[1]: Leaving directory '/build/libgringotts-1.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1
shrinking /nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1/lib/libgringotts.so.2.0.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1/lib
patching script interpreter paths in /nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1
checking for references to /build in /nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1...
/nix/store/c9sj13r60284apmw1q3ncgp5mp57gjpp-libgringotts-1.2.1
```
