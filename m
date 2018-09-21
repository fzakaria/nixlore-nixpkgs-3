From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Fri, 21 Sep 2018 09:33:26 +0000
Message-ID: <46844.c423474073@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-423474073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=ff14121a-168d-4da1-a1bd-bceca80b7572)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99
shrinking /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99/bin/.gimagereader-gtk-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99
checking for references to /build in /nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99...
/nix/store/98l396p2kjlxd94pyl0zzpglbr3j3m4v-gImageReader-3.2.99
```
