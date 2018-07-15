From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.2 -> 0.2.3
Date: Sun, 15 Jul 2018 04:25:34 +0000
Message-ID: <43553.c405066460@nixpkgs.nixlore.dev>
In-Reply-To: <43553@nixpkgs.nixlore.dev>
References: <43553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43553#issuecomment-405066460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43553&attempt_id=5bf8ac93-2931-421f-b445-574bbd329f80)

Attempted: radiotray-ng

Partial log (click to expand)
```
Wrapping program /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3/bin/radiotray-ng
shrinking RPATHs of ELF executables and libraries in /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3
shrinking /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3/bin/.radiotray-ng-wrapped
shrinking /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3/bin/.rtng-bookmark-editor-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3/bin
patching script interpreter paths in /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3
/nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3/bin/..rt2rtng-wrapped-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3...
/nix/store/jqnsinkn5qr9px3v9ksrgjy8f5j65g9c-radiotray-ng-0.2.3
```
