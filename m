From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.3 -> 5.1.4 (18.03)
Date: Mon, 30 Jul 2018 12:55:34 +0000
Message-ID: <44232.c408853330@nixpkgs.nixlore.dev>
In-Reply-To: <44232@nixpkgs.nixlore.dev>
References: <44232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44232#issuecomment-408853330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44232&attempt_id=974eb0ed-3168-4e45-8be3-56668d2ef5d5)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4
shrinking /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4/dbeaver/dbeaver
shrinking /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.700.v20180518-1200/eclipse_1705.so
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4/bin
patching script interpreter paths in /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4
checking for references to /build in /nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4...
/nix/store/cwawhc466v4vp79d0927fqqzq7f38z39-dbeaver-ce-5.1.4
```
