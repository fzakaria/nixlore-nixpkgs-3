From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-websocket-server: Init at 20180414
Date: Mon, 01 Oct 2018 22:39:38 +0000
Message-ID: <47567.c426087803@nixpkgs.nixlore.dev>
In-Reply-To: <47567@nixpkgs.nixlore.dev>
References: <47567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47567#issuecomment-426087803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47567&attempt_id=17fa9463-f855-401f-83de-9e92bd708c92)

Attempted: python27Packages.simple-websocket-server, python36Packages.simple-websocket-server

Partial log (click to expand)
```
Successfully installed SimpleWebSocketServer-0.1.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6faaxpn8qjf8ba0ary3bb3qa0h3139sc-python3.6-simple-websocket-server-20180414
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6faaxpn8qjf8ba0ary3bb3qa0h3139sc-python3.6-simple-websocket-server-20180414/lib
patching script interpreter paths in /nix/store/6faaxpn8qjf8ba0ary3bb3qa0h3139sc-python3.6-simple-websocket-server-20180414
checking for references to /build in /nix/store/6faaxpn8qjf8ba0ary3bb3qa0h3139sc-python3.6-simple-websocket-server-20180414...
/nix/store/0zj0hmpp7naf4phkbplmb27ms31nrr68-python2.7-simple-websocket-server-20180414
/nix/store/6faaxpn8qjf8ba0ary3bb3qa0h3139sc-python3.6-simple-websocket-server-20180414
```
