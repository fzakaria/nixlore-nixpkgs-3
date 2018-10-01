From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-websocket-server: Init at 20180414
Date: Mon, 01 Oct 2018 22:39:00 +0000
Message-ID: <47567.c426087655@nixpkgs.nixlore.dev>
In-Reply-To: <47567@nixpkgs.nixlore.dev>
References: <47567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47567#issuecomment-426087655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47567&attempt_id=c7a73dd9-0cc3-4c4c-9ed3-4ad5248a9430)

Attempted: python27Packages.simple-websocket-server, python36Packages.simple-websocket-server

Partial log (click to expand)
```
Successfully installed SimpleWebSocketServer-0.1.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yd9mkf9m2hijkqg88jidin558lwbs2ph-python3.6-simple-websocket-server-20180414
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yd9mkf9m2hijkqg88jidin558lwbs2ph-python3.6-simple-websocket-server-20180414/lib
patching script interpreter paths in /nix/store/yd9mkf9m2hijkqg88jidin558lwbs2ph-python3.6-simple-websocket-server-20180414
checking for references to /build in /nix/store/yd9mkf9m2hijkqg88jidin558lwbs2ph-python3.6-simple-websocket-server-20180414...
/nix/store/b1jfb981al5371ddbgjvsgh20mh5lw0v-python2.7-simple-websocket-server-20180414
/nix/store/yd9mkf9m2hijkqg88jidin558lwbs2ph-python3.6-simple-websocket-server-20180414
```
