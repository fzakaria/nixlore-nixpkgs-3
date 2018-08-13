From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 0.9.9 -> 0.9.10
Date: Mon, 13 Aug 2018 00:45:17 +0000
Message-ID: <44686.c412383453@nixpkgs.nixlore.dev>
In-Reply-To: <44686@nixpkgs.nixlore.dev>
References: <44686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44686#issuecomment-412383453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44686&attempt_id=09c5f096-e182-41a0-9783-d6b2f83e6aa4)

Attempted: sigil

Partial log (click to expand)
```
shrinking /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/lib/sigil/libsigilgumbo.so
shrinking /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/lib/sigil/libhunspell.so
shrinking /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/lib/sigil/sigil
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/lib  /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/bin
patching script interpreter paths in /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10
/nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10/bin/.sigil-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10...
postPatchMkspecs
/nix/store/nv6ds5cb0faxpl0h38wbazpg1i9zd21c-sigil-0.9.10
```
