From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.4 -> 2.8.5
Date: Wed, 14 Mar 2018 22:31:52 +0000
Message-ID: <37032.c373196972@nixpkgs.nixlore.dev>
In-Reply-To: <37032@nixpkgs.nixlore.dev>
References: <37032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37032#issuecomment-373196972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37032&attempt_id=084b5bba-d2fe-4dde-b35a-23227a9e78ea)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/bin/cbc-pillowfight
shrinking /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/bin/cbc
shrinking /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/lib/libcouchbase_libevent.so
shrinking /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/lib/libcouchbase.so.2.0.53
gzipping man pages under /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/lib  /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5/bin
patching script interpreter paths in /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5
checking for references to /build in /nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5...
/nix/store/b1yhs0w1nfilcqszvbi7nxdncpngy9nk-libcouchbase-2.8.5
```
