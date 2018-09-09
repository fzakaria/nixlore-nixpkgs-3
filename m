From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: Fix build
Date: Sun, 09 Sep 2018 19:51:18 +0000
Message-ID: <46442.c419740393@nixpkgs.nixlore.dev>
In-Reply-To: <46442@nixpkgs.nixlore.dev>
References: <46442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46442#issuecomment-419740393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46442&attempt_id=a5cc41b9-6309-407e-ba07-d1da08969d70)

Attempted: castxml

Partial log (click to expand)
```
-- Installing: /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/man/man1/castxml.1
post-installation fixup
moving /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/man to /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403
shrinking /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/bin/castxml
gzipping man pages under /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403/bin
patching script interpreter paths in /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403
checking for references to /build in /nix/store/7pwk6hmqv0jjdjbi8lvm10cfsc0apv80-CastXML-20180403...
```
