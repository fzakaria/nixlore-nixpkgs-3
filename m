From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.0 -> 1.1.1
Date: Wed, 28 Feb 2018 11:06:45 +0000
Message-ID: <35954.c369205982@nixpkgs.nixlore.dev>
In-Reply-To: <35954@nixpkgs.nixlore.dev>
References: <35954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35954#issuecomment-369205982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35954&attempt_id=d4bc0286-334c-4db5-a607-d4712c586022)

Partial log (click to expand)
```
install -pDm644 pcapfix.1 /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1/share/man/man1/pcapfix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1
shrinking /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1/bin/pcapfix
gzipping man pages under /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1/bin
patching script interpreter paths in /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1
checking for references to /build in /nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1...
/nix/store/6c50g1n4w7k6pv7l0lrbr7996w30kgy4-pcapfix-1.1.1
```
