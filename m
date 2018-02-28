From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shc: 3.9.3 -> 3.9.6
Date: Wed, 28 Feb 2018 17:32:04 +0000
Message-ID: <36020.c369317251@nixpkgs.nixlore.dev>
In-Reply-To: <36020@nixpkgs.nixlore.dev>
References: <36020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36020#issuecomment-369317251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36020&attempt_id=2aa4d33b-1349-4463-a0db-1e1fa95113ba)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6
shrinking /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6/bin/shc
gzipping man pages under /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6/bin
patching script interpreter paths in /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6
checking for references to /build in /nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6...
/nix/store/69cqf4gr6816w6k9vnv4jjn4x3rg0463-shc-3.9.6
```
