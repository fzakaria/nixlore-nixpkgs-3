From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 21:59:18 +0000
Message-ID: <43233.c403320404@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-403320404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43233&attempt_id=64e36344-445e-4725-8960-b2409b5fe258)

Attempted: samba4

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/517bwbca7g0ckljr92bgv9sfav6y1462-samba-4.7.6-dev/lib
patching script interpreter paths in /nix/store/517bwbca7g0ckljr92bgv9sfav6y1462-samba-4.7.6-dev
checking for references to /build in /nix/store/517bwbca7g0ckljr92bgv9sfav6y1462-samba-4.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/aqfm0zkhgakdp2h6kvdlzn3f1kcjnjcr-samba-4.7.6-man
gzipping man pages under /nix/store/aqfm0zkhgakdp2h6kvdlzn3f1kcjnjcr-samba-4.7.6-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/aqfm0zkhgakdp2h6kvdlzn3f1kcjnjcr-samba-4.7.6-man
checking for references to /build in /nix/store/aqfm0zkhgakdp2h6kvdlzn3f1kcjnjcr-samba-4.7.6-man...
/nix/store/ixzlxf5bxjsqr1d08nsvjvssnsish60n-samba-4.7.6
```
