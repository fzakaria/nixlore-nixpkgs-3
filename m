From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.3.0 -> 0.3.1
Date: Thu, 04 Oct 2018 05:09:10 +0000
Message-ID: <47846.c426887134@nixpkgs.nixlore.dev>
In-Reply-To: <47846@nixpkgs.nixlore.dev>
References: <47846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47846#issuecomment-426887134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47846&attempt_id=293058e2-56b8-4b3b-82df-a17feb504042)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bubblewrap-0.3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1
shrinking /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1/bin/bwrap
gzipping man pages under /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1/bin
patching script interpreter paths in /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1
checking for references to /build in /nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1...
/nix/store/f3j8bw20xs56nywlnshfzvcxi628nwxn-bubblewrap-0.3.1
```
