From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: 1.1 -> 1.2
Date: Sat, 24 Nov 2018 20:14:47 +0000
Message-ID: <50994.c441392877@nixpkgs.nixlore.dev>
In-Reply-To: <50994@nixpkgs.nixlore.dev>
References: <50994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50994#issuecomment-441392877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50994&attempt_id=71993cd0-e8c4-4d0c-9983-f114c1cf2556)

Attempted: mako

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2
shrinking /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2/bin/mako
gzipping man pages under /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2/bin
patching script interpreter paths in /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2
/nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2/bin/makoctl: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2...
/nix/store/hqp2k5qidib8886fdc184vajmsc3ag13-mako-1.2
```
