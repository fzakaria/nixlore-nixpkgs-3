From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Wed, 01 Aug 2018 19:30:53 +0000
Message-ID: <42871.c409694145@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-409694145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=78f03f06-37e4-42bd-b7e7-13b73328cd64)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/bin/ocpasswd
shrinking /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/bin/occtl
gzipping man pages under /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/bin  /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/sbin
patching script interpreter paths in /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1
/nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1...
moving /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/sbin/* to /nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1/bin
/nix/store/aaa6vjnrmz4h5579cx406pxpgyjks6pr-ocserv-0.12.1
```
