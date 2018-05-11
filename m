From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.1 -> 1.7.2
Date: Fri, 11 May 2018 11:11:52 +0000
Message-ID: <40333.c388334530@nixpkgs.nixlore.dev>
In-Reply-To: <40333@nixpkgs.nixlore.dev>
References: <40333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40333#issuecomment-388334530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40333&attempt_id=955fc1a9-0c92-4ee1-9c15-b65a5e9d949a)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/bin/dhtscanner
shrinking /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/bin/dhtchat
shrinking /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/bin/dhtnode
shrinking /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/lib  /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2/bin
patching script interpreter paths in /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2
checking for references to /build in /nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2...
/nix/store/ph3qindxphyhrzfvzmrp9mvfklbrsp81-opendht-1.7.2
```
