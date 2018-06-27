From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.8.91-20170228 -> 2.9.0-20180618
Date: Wed, 27 Jun 2018 04:50:40 +0000
Message-ID: <42639.c400541859@nixpkgs.nixlore.dev>
In-Reply-To: <42639@nixpkgs.nixlore.dev>
References: <42639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42639#issuecomment-400541859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42639&attempt_id=44e9fc8f-662b-44a6-90c6-585423f47c94)

Attempted: amarok

Partial log (click to expand)
```
shrinking /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/bin/amarokpkg
shrinking /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/bin/amarok_afttagger
shrinking /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/bin/amarokcollectionscanner
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/lib  /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/bin
patching script interpreter paths in /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618
/nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618/share/kconf_update/amarok-2.4.1-tokens_syntax_update.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/phazz3nmfyna5pfcs6lamafx7a0d883l-amarok-2.9.0-20180618...
postPatchMkspecs
postPatchMkspecs
```
