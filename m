From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.4.2 -> 1.5.1
Date: Sun, 25 Feb 2018 16:12:34 +0000
Message-ID: <35550.c368321664@nixpkgs.nixlore.dev>
In-Reply-To: <35550@nixpkgs.nixlore.dev>
References: <35550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35550#issuecomment-368321664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35550&attempt_id=12492bf1-e096-4e01-a68d-bc408075ddbe)

Partial log (click to expand)
```
gcc  -m64 routines-x86-64bit.o main.o BMP64.a -lm BMPGraphing64.a -o bandwidth64 
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1
shrinking /nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1/bin/bandwidth64
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1/bin 
patching script interpreter paths in /nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1
checking for references to /tmp/nix-build-bandwidth-1.5.1.drv-0 in /nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1...
/nix/store/95n2hf0qk7qb85jav2mh395jxixb5145-bandwidth-1.5.1
```
