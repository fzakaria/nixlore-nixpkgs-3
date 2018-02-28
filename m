From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.11 -> 1.3.15
Date: Wed, 28 Feb 2018 18:29:40 +0000
Message-ID: <36049.c369335962@nixpkgs.nixlore.dev>
In-Reply-To: <36049@nixpkgs.nixlore.dev>
References: <36049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36049#issuecomment-369335962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36049&attempt_id=010f04be-f8f4-4a90-bd3c-e7e0a1e72916)

Partial log (click to expand)
```
shrinking /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/bin/tdbdump
shrinking /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/bin/tdbrestore
shrinking /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/lib/libtdb.so.1.3.15
shrinking /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/lib/python2.7/site-packages/tdb.so
gzipping man pages under /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/lib  /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15/bin
patching script interpreter paths in /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15
checking for references to /build in /nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15...
/nix/store/dfvijlww5v2ywpdjwr7mychz3mg4a0c1-tdb-1.3.15
```
