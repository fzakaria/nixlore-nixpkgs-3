From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180708 -> 0.0.20180802
Date: Sun, 05 Aug 2018 07:22:29 +0000
Message-ID: <44490.c410501286@nixpkgs.nixlore.dev>
In-Reply-To: <44490@nixpkgs.nixlore.dev>
References: <44490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44490#issuecomment-410501286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44490&attempt_id=7ef267d4-9602-4069-9b8f-f51590217fbc)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802
shrinking /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802/bin/wg
gzipping man pages under /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802/lib  /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802/bin
patching script interpreter paths in /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802
/nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802...
/nix/store/yhrypiynfhyr4afbhmgsilnympwqsfmy-wireguard-tools-0.0.20180802
```
