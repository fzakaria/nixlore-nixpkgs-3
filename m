From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums.lv2: 0.3.0 -> 0.3.1
Date: Tue, 27 Nov 2018 22:24:49 +0000
Message-ID: <51127.c442241183@nixpkgs.nixlore.dev>
In-Reply-To: <51127@nixpkgs.nixlore.dev>
References: <51127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51127#issuecomment-442241183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51127&attempt_id=e99b8477-78c9-457b-91aa-9a87208fd68b)

Attempted: avldrums-lv2

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1
shrinking /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1/lib/lv2/avldrums.lv2/avldrums.so
shrinking /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1/lib/lv2/avldrums.lv2/avldrumsUI_gl.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1/lib
patching script interpreter paths in /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1
checking for references to /build in /nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1...
/nix/store/14jilgn214bss2rqj1xdvl3m5xqgdijz-avldrums.lv2-0.3.1
```
