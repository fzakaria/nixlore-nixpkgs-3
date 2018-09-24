From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzy: 0.9 -> 1.0
Date: Mon, 24 Sep 2018 20:09:10 +0000
Message-ID: <47295.c424107701@nixpkgs.nixlore.dev>
In-Reply-To: <47295@nixpkgs.nixlore.dev>
References: <47295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47295#issuecomment-424107701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47295&attempt_id=3230f00b-34fc-4b2d-ba24-a47f820e6cd8)

Attempted: fzy

Partial log (click to expand)
```
chmod 644 /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0/share/man/man1/fzy.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0
shrinking /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0/bin/fzy
gzipping man pages under /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0/bin
patching script interpreter paths in /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0
checking for references to /build in /nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0...
/nix/store/acrqxw36iia9rfjcwwl8zx29m48cn6f2-fzy-1.0
```
