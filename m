From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.0 -> 3.0.2
Date: Thu, 12 Jul 2018 12:33:53 +0000
Message-ID: <43406.c404496531@nixpkgs.nixlore.dev>
In-Reply-To: <43406@nixpkgs.nixlore.dev>
References: <43406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43406#issuecomment-404496531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43406&attempt_id=42453c92-2824-4ed1-acf3-f4431bef4c98)

Attempted: libmodsecurity

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2
shrinking /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2/bin/modsec-rules-check
shrinking /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2/lib/libmodsecurity.so.3.0.2
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2/lib  /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2/bin
patching script interpreter paths in /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2
checking for references to /build in /nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2...
/nix/store/0041s23li8rk25h5yp589ad6hvmh0a99-libmodsecurity-3.0.2
```
