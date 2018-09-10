From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-streaming-server: init at 0.11.0
Date: Mon, 10 Sep 2018 16:56:31 +0000
Message-ID: <46405.c419984309@nixpkgs.nixlore.dev>
In-Reply-To: <46405@nixpkgs.nixlore.dev>
References: <46405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46405#issuecomment-419984309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46405&attempt_id=02656824-7d2d-44cf-bb71-f8e2b7865493)

Attempted: nats-streaming-server

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin
shrinking /nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin/bin/nats-streaming-server
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin/bin
patching script interpreter paths in /nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin
checking for references to /build in /nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/7ki8dydbxjcycxg2h5wsg816ibxffdzb-nats-streaming-server-0.11.0-bin
```
