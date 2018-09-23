From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:55:39 +0000
Message-ID: <47219.c423818338@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423818338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=ff1e27cc-b576-45b2-b9cf-79558fd2eafa)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g1z8rmgqaw2vbzny6b3qkwd0jzp7zlww-libxcb-1.13-man
gzipping man pages under /nix/store/g1z8rmgqaw2vbzny6b3qkwd0jzp7zlww-libxcb-1.13-man/share/man/
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g1z8rmgqaw2vbzny6b3qkwd0jzp7zlww-libxcb-1.13-man
checking for references to /build in /nix/store/g1z8rmgqaw2vbzny6b3qkwd0jzp7zlww-libxcb-1.13-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/770jlmijb95r77i1pdg22c99q27gjdli-libxcb-1.13-doc
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/770jlmijb95r77i1pdg22c99q27gjdli-libxcb-1.13-doc
checking for references to /build in /nix/store/770jlmijb95r77i1pdg22c99q27gjdli-libxcb-1.13-doc...
/nix/store/71w0acriph5k1k2bn5nx7mp59ds6bvbz-libxcb-1.13
```
