From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Tue, 11 Sep 2018 22:38:34 +0000
Message-ID: <46551.c420449897@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420449897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=503a9889-2c98-4826-98e0-09caf875c410)

Attempted: scs

Partial log (click to expand)
```
/nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2
shrinking /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2/lib/libscsdir.so
shrinking /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2/lib/libscsindir.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2/lib
patching script interpreter paths in /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2
checking for references to /build in /nix/store/9icbcrxjnhwvqypc3gvsmb9lyhjwz2yn-scs-2.0.2...
```
