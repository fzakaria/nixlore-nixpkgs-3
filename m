From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.9 -> 2.1.3
Date: Thu, 20 Sep 2018 14:14:48 +0000
Message-ID: <46984.c423199492@nixpkgs.nixlore.dev>
In-Reply-To: <46984@nixpkgs.nixlore.dev>
References: <46984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46984#issuecomment-423199492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46984&attempt_id=8a2a144e-56fc-403a-a0d3-8e16adaba2cc)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.1.3'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3
shrinking /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3/lib/pgroonga.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3/lib  /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3/bin
patching script interpreter paths in /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3
checking for references to /build in /nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3...
/nix/store/39knn7ml6hdsis308bq408xbrvn4fc4v-pgroonga-2.1.3
```
