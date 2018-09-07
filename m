From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.2 -> 2.9.4
Date: Fri, 07 Sep 2018 01:29:49 +0000
Message-ID: <46254.c419291791@nixpkgs.nixlore.dev>
In-Reply-To: <46254@nixpkgs.nixlore.dev>
References: <46254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46254#issuecomment-419291791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46254&attempt_id=a8725472-e76f-4593-acad-e8e5e9745b39)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/bin/cbc-pillowfight
shrinking /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/bin/cbc
shrinking /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/lib/libcouchbase_libevent.so
shrinking /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/lib/libcouchbase.so.2.0.60
gzipping man pages under /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/lib  /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4/bin
patching script interpreter paths in /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4
checking for references to /build in /nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4...
/nix/store/q8hw50h8lpgj08mlmj73xmy1krqd0csd-libcouchbase-2.9.4
```
