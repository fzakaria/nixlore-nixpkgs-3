From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bitlbee: add pam option
Date: Mon, 01 Oct 2018 17:42:01 +0000
Message-ID: <47603.c425997507@nixpkgs.nixlore.dev>
In-Reply-To: <47603@nixpkgs.nixlore.dev>
References: <47603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47603#issuecomment-425997507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47603&attempt_id=7a0130c6-e4cd-4e11-bc90-5cb7cac40479)

Attempted: bitlbee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1
shrinking /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/sbin/bitlbee
gzipping man pages under /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/lib  /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/sbin
patching script interpreter paths in /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1
checking for references to /build in /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1...
moving /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/sbin/* to /nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1/bin
/nix/store/aswf1d61g7jlwvdzp0i6y9vc0j6lzgg9-bitlbee-3.5.1
```
