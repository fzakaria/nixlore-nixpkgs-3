From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.2 -> 1.2.3
Date: Thu, 06 Sep 2018 21:27:21 +0000
Message-ID: <46209.c419246904@nixpkgs.nixlore.dev>
In-Reply-To: <46209@nixpkgs.nixlore.dev>
References: <46209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46209#issuecomment-419246904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46209&attempt_id=cc818720-3f25-4f5a-ba38-0b1cd82fb23f)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/lib/qmmp/Effect/libladspa.so
shrinking /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/lib/qmmp/Effect/libcrossfade.so
shrinking /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/lib/qmmp/Effect/libstereo.so
/nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3
shrinking /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/bin/qmmp
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/lib  /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3/bin
patching script interpreter paths in /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3
checking for references to /build in /nix/store/3sfmcyz5d82fskhw1fb4621jn7a9xa8a-qmmp-1.2.3...
postPatchMkspecs
```
