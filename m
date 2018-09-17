From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: 0.0.1 -> 0.0.3
Date: Mon, 17 Sep 2018 22:38:20 +0000
Message-ID: <46808.c422194720@nixpkgs.nixlore.dev>
In-Reply-To: <46808@nixpkgs.nixlore.dev>
References: <46808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46808#issuecomment-422194720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46808&attempt_id=797ac842-4218-49ba-b33d-19822318e498)

Attempted: krakenx

Partial log (click to expand)
```
/build/krakenx-0.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3/lib  /nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3/bin
patching script interpreter paths in /nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3
checking for references to /build in /nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3...
wrapping `/nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3/bin/colctl.py'...
wrapping `/nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3/bin/colctl'...
/nix/store/d7vhl3d1mn1ppkc2cfkb7dyclk58hahq-krakenx-0.0.3
```
