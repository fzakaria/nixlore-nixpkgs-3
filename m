From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Wed, 12 Sep 2018 19:11:20 +0000
Message-ID: <46551.c420764222@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420764222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=a164bf7b-8264-4545-aaf2-437c4caeb222)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2
shrinking /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2/lib/libscsindir.so
shrinking /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2/lib/libscsdir.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2/lib
patching script interpreter paths in /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2
checking for references to /build in /nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2...
/nix/store/1ald6dpsica3cb7m58svcs9bl87az6fh-scs-2.0.2
```
