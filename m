From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aesop: fix build with vala_42
Date: Tue, 18 Sep 2018 18:15:03 +0000
Message-ID: <46848.c422494785@nixpkgs.nixlore.dev>
In-Reply-To: <46848@nixpkgs.nixlore.dev>
References: <46848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46848#issuecomment-422494785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46848&attempt_id=180504cd-e231-42e3-83e2-8804dc742330)

Attempted: aesop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5/bin/com.github.lainsce.aesop
shrinking RPATHs of ELF executables and libraries in /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5
shrinking /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5/bin/.com.github.lainsce.aesop-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5/bin
patching script interpreter paths in /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5
checking for references to /build in /nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5...
/nix/store/2z2v30gpk7minz1wrp7q25ijksmb7893-aesop-1.0.5
```
