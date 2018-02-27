From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.7.6 -> 2.8.4
Date: Tue, 27 Feb 2018 05:49:28 +0000
Message-ID: <35770.c368755443@nixpkgs.nixlore.dev>
In-Reply-To: <35770@nixpkgs.nixlore.dev>
References: <35770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35770#issuecomment-368755443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35770&attempt_id=1fd15669-7ec9-4bb8-a492-9ce18acefaf9)

Partial log (click to expand)
```
shrinking /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/bin/cbc
shrinking /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/bin/cbc-n1qlback
shrinking /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/bin/cbc-pillowfight
shrinking /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/lib/libcouchbase.so.2.0.52
shrinking /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/lib/libcouchbase_libevent.so
gzipping man pages under /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/lib  /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4/bin 
patching script interpreter paths in /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4
checking for references to /tmp/nix-build-libcouchbase-2.8.4.drv-0 in /nix/store/ag3ka0qv88321ih0gdn743p167vqmvdn-libcouchbase-2.8.4...
```
