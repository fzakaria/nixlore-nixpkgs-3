From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: unstable-2018-02-11 -> unstable-2018-03-10
Date: Fri, 16 Mar 2018 07:24:46 +0000
Message-ID: <37160.c373626049@nixpkgs.nixlore.dev>
In-Reply-To: <37160@nixpkgs.nixlore.dev>
References: <37160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37160#issuecomment-373626049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37160&attempt_id=51f65948-cbbc-43ee-8371-2b5cf448ea8a)

Attempted: dino

Partial log (click to expand)
```
shrinking /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib/libdino.so.0.0
shrinking /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib/libxmpp-vala.so.0.1
shrinking /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib/dino/plugins/http-files.so
shrinking /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib/dino/plugins/openpgp.so
shrinking /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib/dino/plugins/omemo.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/lib  /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10/bin 
patching script interpreter paths in /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10
checking for references to /tmp/nix-build-dino-unstable-2018-03-10.drv-0 in /nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10...
/nix/store/i3m68kd5979m4870bvi2911ddgpfhn9l-dino-unstable-2018-03-10
```
