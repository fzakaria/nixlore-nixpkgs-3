From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 1.3.0 -> 1.3.2
Date: Fri, 13 Jul 2018 12:06:46 +0000
Message-ID: <43477.c404814143@nixpkgs.nixlore.dev>
In-Reply-To: <43477@nixpkgs.nixlore.dev>
References: <43477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43477#issuecomment-404814143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43477&attempt_id=4b3f89dd-bb93-4aaa-8bca-9fd1bcec7362)

Attempted: dnsdist

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dnsdist-1.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2
shrinking /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2/bin/dnsdist
gzipping man pages under /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2/lib  /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2/bin
patching script interpreter paths in /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2
checking for references to /build in /nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2...
/nix/store/d48r096ff9iacq8dryaa0c18gk6r7jjc-dnsdist-1.3.2
```
