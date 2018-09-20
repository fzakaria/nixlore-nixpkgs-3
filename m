From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libburn: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 19:04:44 +0000
Message-ID: <47034.c423297372@nixpkgs.nixlore.dev>
In-Reply-To: <47034@nixpkgs.nixlore.dev>
References: <47034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47034#issuecomment-423297372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47034&attempt_id=77b9fb1c-6494-4fc8-ac80-c2108c8c040f)

Attempted: libburn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0
shrinking /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0/bin/cdrskin
shrinking /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0/lib/libburn.so.4.103.0
gzipping man pages under /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0/lib  /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0/bin
patching script interpreter paths in /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0
checking for references to /build in /nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0...
/nix/store/31ipp6jvvl7avgqrml5jzdis59nicnf0-libburn-1.5.0
```
