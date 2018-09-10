From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.6 -> 5.2.0 (18.09)
Date: Mon, 10 Sep 2018 01:21:13 +0000
Message-ID: <46457.c419761344@nixpkgs.nixlore.dev>
In-Reply-To: <46457@nixpkgs.nixlore.dev>
References: <46457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46457#issuecomment-419761344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46457&attempt_id=466a9f2c-a05b-434e-a863-f7680346611f)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0
shrinking /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0/bin
patching script interpreter paths in /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0
checking for references to /build in /nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0...
/nix/store/41w1dajd97f9gawl6nyhc1wk57fjm8db-dbeaver-ce-5.2.0
```
