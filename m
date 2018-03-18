From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sun, 18 Mar 2018 01:08:05 +0000
Message-ID: <37267.c373964838@nixpkgs.nixlore.dev>
In-Reply-To: <37267@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#issuecomment-373964838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37267&attempt_id=2a996a22-7f5f-4268-bbd5-6b587a0d2a48)

Attempted: libvorbis, tremor

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/44jrj24ifq5g7zrqf8746ghr4217agf3-libvorbis-1.3.6-dev/lib
patching script interpreter paths in /nix/store/44jrj24ifq5g7zrqf8746ghr4217agf3-libvorbis-1.3.6-dev
checking for references to /build in /nix/store/44jrj24ifq5g7zrqf8746ghr4217agf3-libvorbis-1.3.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2pb4jmacab9mradvypnd1ngzq4yacm99-libvorbis-1.3.6-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2pb4jmacab9mradvypnd1ngzq4yacm99-libvorbis-1.3.6-doc
checking for references to /build in /nix/store/2pb4jmacab9mradvypnd1ngzq4yacm99-libvorbis-1.3.6-doc...
/nix/store/mjs423lw96jra0ggn74n2rpr9yigggls-libvorbis-1.3.6
/nix/store/skxkhis20dyd658gjr2arb0f0b0l0n97-tremor-git-562307a4a7082e24553f3d2c55dab397a17c4b4f
```
