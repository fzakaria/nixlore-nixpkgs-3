From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.2 -> 2.9.4
Date: Fri, 07 Sep 2018 01:24:50 +0000
Message-ID: <46254.c419291076@nixpkgs.nixlore.dev>
In-Reply-To: <46254@nixpkgs.nixlore.dev>
References: <46254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46254#issuecomment-419291076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46254&attempt_id=6a7e06c2-667c-4c6a-b69a-cc58c85525dd)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/bin/cbc-proxy
shrinking /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/bin/cbc-pillowfight
shrinking /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/bin/cbc-subdoc
shrinking /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/lib/libcouchbase.so.2.0.60
shrinking /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/lib/libcouchbase_libevent.so
gzipping man pages under /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/lib  /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4/bin
patching script interpreter paths in /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4
checking for references to /build in /nix/store/51a2v5dhannhvx1sm8j12k2b1hvkv5qx-libcouchbase-2.9.4...
```
