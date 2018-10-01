From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-websocket-server: Init at 20180414
Date: Mon, 01 Oct 2018 22:39:24 +0000
Message-ID: <47567.c426087747@nixpkgs.nixlore.dev>
In-Reply-To: <47567@nixpkgs.nixlore.dev>
References: <47567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47567#issuecomment-426087747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47567&attempt_id=256717f6-93c1-4e8d-9d29-bef092a8ce0a)

Attempted: python27Packages.simple-websocket-server, python36Packages.simple-websocket-server

Partial log (click to expand)
```
Processing ./SimpleWebSocketServer-0.1.0-py3-none-any.whl
Installing collected packages: SimpleWebSocketServer
Successfully installed SimpleWebSocketServer-0.1.0
/private/tmp/nix-build-python3.6-simple-websocket-server-20180414.drv-0/source
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvr9yh988q6af793fhiz95300qm923km-python3.6-simple-websocket-server-20180414/lib
patching script interpreter paths in /nix/store/dvr9yh988q6af793fhiz95300qm923km-python3.6-simple-websocket-server-20180414
/nix/store/cn4yfw08wrwnf8ajl7p8a8daz8zn5r4s-python2.7-simple-websocket-server-20180414
/nix/store/dvr9yh988q6af793fhiz95300qm923km-python3.6-simple-websocket-server-20180414
```
