From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 13:10:02 +0000
Message-ID: <45703.c416578027@nixpkgs.nixlore.dev>
In-Reply-To: <45703@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#issuecomment-416578027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45703&attempt_id=10656211-fc52-4b01-83cf-6e1b3f1bae8d)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mijnj0h01h8bws6rjcdgkx987zwwi6dh-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/mijnj0h01h8bws6rjcdgkx987zwwi6dh-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mijnj0h01h8bws6rjcdgkx987zwwi6dh-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/mijnj0h01h8bws6rjcdgkx987zwwi6dh-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/jp06bg8ihc7k3zkaf3nj0p7cryg94fwz-e2fsprogs-1.44.4-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jp06bg8ihc7k3zkaf3nj0p7cryg94fwz-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/jp06bg8ihc7k3zkaf3nj0p7cryg94fwz-e2fsprogs-1.44.4-info...
/nix/store/dsvlh80s41b0zcr8ssiy9ca81y207ax1-e2fsprogs-1.44.4-bin
```
