From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Sun, 23 Sep 2018 03:10:32 +0000
Message-ID: <47166.c423788545@nixpkgs.nixlore.dev>
In-Reply-To: <47166@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#issuecomment-423788545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47166&attempt_id=b256b3db-6f06-4669-bb0b-f0164d6e51ce)

Attempted: crystal, icr, scry, shards

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry
shrinking /nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry/bin/scry
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry/bin
patching script interpreter paths in /nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry
checking for references to /build in /nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry...
/nix/store/dcv1h9nq34aw31dw5jh2ddndrvzn2nf7-crystal-0.26.1
/nix/store/cr7pxrz1mhwvaz72983gnps7jxrzwqll-icr
/nix/store/3pzz5grjyl61hgxdnbnmva2ix7vw456i-scry
/nix/store/swswjby35rflm8n7v53yqwfx9flgx21n-shards-0.8.1
```
