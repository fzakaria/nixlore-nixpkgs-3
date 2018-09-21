From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.11 -> 0.0.14
Date: Fri, 21 Sep 2018 13:22:04 +0000
Message-ID: <47116.c423528927@nixpkgs.nixlore.dev>
In-Reply-To: <47116@nixpkgs.nixlore.dev>
References: <47116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47116#issuecomment-423528927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47116&attempt_id=9ef284d6-c9b9-4b84-b553-7154d6cabbbe)

Attempted: pyre

Partial log (click to expand)
```
Successfully installed pyre-check-0.0.14
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14
shrinking /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14/bin/pyre.bin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14/lib  /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14/bin
patching script interpreter paths in /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14
checking for references to /build in /nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14...
wrapping `/nix/store/163xcswicggyv9nqi1f4qfdha0y0lx6l-pyre-check-0.0.14/bin/pyre'...
```
