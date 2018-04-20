From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peek: 1.3.0 -> 1.3.1
Date: Fri, 20 Apr 2018 08:41:52 +0000
Message-ID: <39205.c383028007@nixpkgs.nixlore.dev>
In-Reply-To: <39205@nixpkgs.nixlore.dev>
References: <39205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39205#issuecomment-383028007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39205&attempt_id=af47c012-2bf4-488f-8376-77e5322a94b7)

Attempted: peek

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1/bin/peek
shrinking RPATHs of ELF executables and libraries in /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1
shrinking /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1/bin/.peek-wrapped
gzipping man pages under /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1/bin
patching script interpreter paths in /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1
checking for references to /build in /nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1...
/nix/store/1kiwbr7yz7024i9hdv7sg5q85cfmdiij-peek-1.3.1
```
