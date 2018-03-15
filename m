From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.8.1 -> 1.9.0
Date: Thu, 15 Mar 2018 09:21:01 +0000
Message-ID: <37081.c373311174@nixpkgs.nixlore.dev>
In-Reply-To: <37081@nixpkgs.nixlore.dev>
References: <37081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37081#issuecomment-373311174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37081&attempt_id=6a79a0e7-0454-488e-af65-d88ed04988cf)

Attempted: poco

Partial log (click to expand)
```
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoDataSQLite.so.60
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoRedis.so.60
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoData.so.60
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoMongoDB.so.60
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoUtil.so.60
shrinking /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib/libPocoZip.so.60
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/lib  /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0/bin
patching script interpreter paths in /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0
checking for references to /build in /nix/store/n66s6hq39pqk83sn77pz2ff02m642hzs-poco-1.9.0...
```
