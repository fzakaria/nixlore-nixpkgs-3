From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 0.9.9 -> 0.9.10
Date: Mon, 13 Aug 2018 00:37:47 +0000
Message-ID: <44686.c412383013@nixpkgs.nixlore.dev>
In-Reply-To: <44686@nixpkgs.nixlore.dev>
References: <44686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44686#issuecomment-412383013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44686&attempt_id=bf9fec33-7bf4-4862-a3bd-444e0f96e4fa)

Attempted: sigil

Partial log (click to expand)
```
shrinking /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/lib/sigil/sigil
shrinking /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/lib/sigil/libsigilgumbo.so
shrinking /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/lib/sigil/libhunspell.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/lib  /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/bin
patching script interpreter paths in /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10
/nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10/bin/.sigil-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10...
postPatchMkspecs
/nix/store/rffswsn68mscz4zkwjbzx26hxmzfc5g6-sigil-0.9.10
```
