From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.1.1 -> 1.1.2
Date: Wed, 21 Nov 2018 09:57:44 +0000
Message-ID: <50700.c440604323@nixpkgs.nixlore.dev>
In-Reply-To: <50700@nixpkgs.nixlore.dev>
References: <50700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50700#issuecomment-440604323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50700&attempt_id=d11819a4-8baa-4162-a622-d75bc89a913f)

Attempted: libnftnl

Partial log (click to expand)
```
 /nix/store/jkgbirmbm7rjphgxxnag2axwzz9in60a-coreutils-8.30/bin/install -c -m 644 libnftnl.pc '/nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2/lib/pkgconfig'
make[2]: Leaving directory '/build/libnftnl-1.1.2'
make[1]: Leaving directory '/build/libnftnl-1.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2
shrinking /nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2/lib/libnftnl.so.11.0.0
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2/lib
patching script interpreter paths in /nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2
checking for references to /build/ in /nix/store/9l02fqan3xnw80yr4r4kkrbza9g1v4xp-libnftnl-1.1.2...
```
