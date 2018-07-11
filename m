From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 1.5.0 -> 2.0.0
Date: Wed, 11 Jul 2018 12:57:58 +0000
Message-ID: <43348.c404159429@nixpkgs.nixlore.dev>
In-Reply-To: <43348@nixpkgs.nixlore.dev>
References: <43348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43348#issuecomment-404159429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43348&attempt_id=01a8d269-9af2-4918-96fb-40d97133fd47)

Attempted: clipster

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0/bin
patching script interpreter paths in /nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0
/nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0/bin/clipster: interpreter directive changed from "/usr/bin/python3" to "/nix/store/w11czlkdxwlfg9wki789ad5w7b6zbfxb-python3-3.6.5-env/bin/python3"
checking for references to /build in /nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0...
Wrapping program /nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0/bin/clipster
/nix/store/pm49nycmmhq392xhznnyss2zw0jjfpwa-clipster-2.0.0
```
