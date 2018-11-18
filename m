From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynx: 2.8.9dev.17 -> 2.8.9rel.1
Date: Sun, 18 Nov 2018 22:49:38 +0000
Message-ID: <50636.c439733194@nixpkgs.nixlore.dev>
In-Reply-To: <50636@nixpkgs.nixlore.dev>
References: <50636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50636#issuecomment-439733194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50636&attempt_id=7e8950bc-7b87-4ab4-8cae-112934a3b766)

Attempted: lynx

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1
shrinking /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1/bin/lynx
gzipping man pages under /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1/bin
patching script interpreter paths in /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1
checking for references to /build in /nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1...
/nix/store/59ywvai4j0nyhvlzjshzzla7mp8amnck-lynx-2.8.9rel.1
```
