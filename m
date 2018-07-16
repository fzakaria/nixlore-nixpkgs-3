From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: cleanups
Date: Mon, 16 Jul 2018 19:41:57 +0000
Message-ID: <43623.c405358228@nixpkgs.nixlore.dev>
In-Reply-To: <43623@nixpkgs.nixlore.dev>
References: <43623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43623#issuecomment-405358228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43623&attempt_id=b755a56e-bcc4-4f2f-a5c2-bfc00d14228a)

Attempted: clp, libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libClp.so.1.13.11
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libCoinUtils.so.3.10.14
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libOsiClp.so.1.13.11
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libOsiCommonTests.so.1.12.9
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libClpSolver.so.1.13.11
shrinking /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib/libOsi.so.1.12.9
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/lib  /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11/bin 
patching script interpreter paths in /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11
checking for references to /tmp/nix-build-clp-1.16.11.drv-0 in /nix/store/0122d02r9svw3l4c9wmnxs4nx5wd89xw-clp-1.16.11...
```
