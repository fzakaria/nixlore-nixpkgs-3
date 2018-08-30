From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.2 -> 0.42.3
Date: Thu, 30 Aug 2018 22:44:35 +0000
Message-ID: <45824.c417491343@nixpkgs.nixlore.dev>
In-Reply-To: <45824@nixpkgs.nixlore.dev>
References: <45824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45824#issuecomment-417491343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45824&attempt_id=aed74b70-5ef5-4e2e-a0af-f0ae9b785ad3)

Attempted: libivykis

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ivykis-0.42.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3
shrinking /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3/lib/libivykis.so.0.5.5
gzipping man pages under /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3/lib
patching script interpreter paths in /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3
checking for references to /build in /nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3...
/nix/store/dsh1cgj7gi4xlkw6rrhjj6md302gi92s-libivykis-0.42.3
```
