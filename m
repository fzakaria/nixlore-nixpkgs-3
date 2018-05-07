From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.6 -> 2.8.7
Date: Mon, 07 May 2018 09:18:27 +0000
Message-ID: <40088.c387008275@nixpkgs.nixlore.dev>
In-Reply-To: <40088@nixpkgs.nixlore.dev>
References: <40088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40088#issuecomment-387008275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40088&attempt_id=436bb039-1a1c-4d2a-a042-f56a0f6819da)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/bin/cbc-pillowfight
shrinking /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/bin/cbc
shrinking /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/lib/libcouchbase_libevent.so
shrinking /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/lib/libcouchbase.so.2.0.55
gzipping man pages under /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/lib  /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7/bin
patching script interpreter paths in /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7
checking for references to /build in /nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7...
/nix/store/yzwrwbgvr8rb5drslpwk642h4gp3p6kc-libcouchbase-2.8.7
```
