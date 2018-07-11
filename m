From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radare2: 2.6.0 -> 2.7.0; radare2-cutter: 1.4 -> 1.5
Date: Wed, 11 Jul 2018 00:35:57 +0000
Message-ID: <43309.c404008129@nixpkgs.nixlore.dev>
In-Reply-To: <43309@nixpkgs.nixlore.dev>
References: <43309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43309#issuecomment-404008129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43309&attempt_id=c167ca8c-d75d-4e83-b2bc-2cb9031f0211)

Attempted: cutter, radare2, radare2-cutter

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvacj3qcxmz90ayxa0r0mpch2qldpar3-radare2-cutter-1.5/bin
patching script interpreter paths in /nix/store/kvacj3qcxmz90ayxa0r0mpch2qldpar3-radare2-cutter-1.5
checking for references to /build in /nix/store/kvacj3qcxmz90ayxa0r0mpch2qldpar3-radare2-cutter-1.5...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/i6gncjr1ylz29l0xh5n0n4ix3wnhag9i-cutter-1.04
/nix/store/4swf09azdvgzm0pykwn9j2yyh3vic0rh-radare2-2.7.0
/nix/store/kvacj3qcxmz90ayxa0r0mpch2qldpar3-radare2-cutter-1.5
```
