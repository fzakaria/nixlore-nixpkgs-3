From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephoto: add dependency on mesa_noglu.dev
Date: Fri, 21 Sep 2018 16:03:30 +0000
Message-ID: <47136.c423586575@nixpkgs.nixlore.dev>
In-Reply-To: <47136@nixpkgs.nixlore.dev>
References: <47136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47136#issuecomment-423586575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47136&attempt_id=ca83c552-6f91-4b55-9a82-c08e05e87755)

Attempted: enlightenment.ephoto

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5
shrinking /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5/lib/ephoto/ephoto_thumbnail
shrinking /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5/bin/ephoto
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5/lib  /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5/bin
patching script interpreter paths in /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5
checking for references to /build in /nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5...
/nix/store/jrlrpq4zb8qspjg880pndif4vkswncv1-ephoto-1.5
```
