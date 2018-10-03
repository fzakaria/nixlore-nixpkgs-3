From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Wed, 03 Oct 2018 17:24:01 +0000
Message-ID: <47780.c426723718@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-426723718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=5cd23cff-6003-49ae-8ae5-560ba503d45c)

Attempted: iptables

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0/lib  /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0/bin  /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0/sbin
patching script interpreter paths in /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0
checking for references to /build in /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0...
moving /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0/sbin/* to /nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/l9694wjis3dr9c5jb08hsl4s8da64fmn-iptables-1.8.0-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9694wjis3dr9c5jb08hsl4s8da64fmn-iptables-1.8.0-dev/lib
patching script interpreter paths in /nix/store/l9694wjis3dr9c5jb08hsl4s8da64fmn-iptables-1.8.0-dev
checking for references to /build in /nix/store/l9694wjis3dr9c5jb08hsl4s8da64fmn-iptables-1.8.0-dev...
/nix/store/sry0n8yp34jkxacrxzfdrzg5vzs78phl-iptables-1.8.0
```
