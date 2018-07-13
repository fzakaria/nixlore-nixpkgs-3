From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.3 -> 2.3.1
Date: Fri, 13 Jul 2018 08:13:21 +0000
Message-ID: <43464.c404760929@nixpkgs.nixlore.dev>
In-Reply-To: <43464@nixpkgs.nixlore.dev>
References: <43464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43464#issuecomment-404760929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43464&attempt_id=924032bc-0ea6-4d21-a95c-623acdf742ed)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1
shrinking /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1/bin/mscore
gzipping man pages under /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1/bin
patching script interpreter paths in /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1
checking for references to /build in /nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1...
postPatchMkspecs
/nix/store/dg1ksqcll4v4frhzvmphy363r9yjqpwl-musescore-2.3.1
```
