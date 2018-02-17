From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: init at 1.8.0
Date: Sat, 17 Feb 2018 11:05:30 +0000
Message-ID: <33247.c366433928@nixpkgs.nixlore.dev>
In-Reply-To: <33247@nixpkgs.nixlore.dev>
References: <33247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33247#issuecomment-366433928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33247&attempt_id=45c49d3f-6223-4759-a270-a4a11f0b629b)

Partial log (click to expand)
```
shrinking /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0/bin/message_aggregator
shrinking /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0/bin/udp_daemon
shrinking /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0/bin/wsjtx
gzipping man pages under /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0/bin
patching script interpreter paths in /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0
checking for references to /build in /nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0...
postPatchMkspecs
/nix/store/603zqxj4gxirazdg9birk5730530z3gn-wsjtx-1.8.0
```
