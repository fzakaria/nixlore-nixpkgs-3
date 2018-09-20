From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgraphviewer: 2.4.2 -> 2.4.3
Date: Thu, 20 Sep 2018 18:55:43 +0000
Message-ID: <47031.c423294741@nixpkgs.nixlore.dev>
In-Reply-To: <47031@nixpkgs.nixlore.dev>
References: <47031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47031#issuecomment-423294741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47031&attempt_id=03da0209-93db-4dbf-9f11-437ad55a2c89)

Attempted: kgraphviewer

Partial log (click to expand)
```
shrinking /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3/bin/.kgraphviewer-wrapped
shrinking /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3/lib/libkgraphviewer.so.2.4.3
shrinking /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3/lib/qt-5.11/plugins/kgraphviewerpart.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3/lib  /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3/bin
patching script interpreter paths in /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3
checking for references to /build in /nix/store/jvi02y3ab8fjw5fqbswhfprkd6c9mgmr-kgraphviewer-2.4.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```
