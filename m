From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.32 -> 0.33
Date: Sat, 27 Jan 2018 09:31:52 +0000
Message-ID: <34320.r92021662@nixpkgs.nixlore.dev>
In-Reply-To: <34320@nixpkgs.nixlore.dev>
References: <34320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34320#pullrequestreview-92021662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33/lib  /nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33/bin
patching script interpreter paths in /nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33
/nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33...
/nix/store/v6a5jjrfmpm4bvj24bz2jywy4r901550-spectre-meltdown-checker-0.33
```
