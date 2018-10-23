From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7.5 -> 2.8
Date: Tue, 23 Oct 2018 06:29:15 +0000
Message-ID: <48855.c432110928@nixpkgs.nixlore.dev>
In-Reply-To: <48855@nixpkgs.nixlore.dev>
References: <48855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48855#issuecomment-432110928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48855&attempt_id=d6164b9c-7d02-4e9b-82e1-3cba3cd2fbcd)

Attempted: zimg

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8
shrinking /nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8/lib/libzimg.so.2.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8/lib
patching script interpreter paths in /nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8
checking for references to /build in /nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8...
/nix/store/4vablf3cyfk7a66xj23mwkf8s2i85zf1-zimg-2.8
```
