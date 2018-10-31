From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libversion: 2.7.0 -> 2.8.1; py-libversion: 1.0.0 -> 1.1.2
Date: Wed, 31 Oct 2018 03:28:19 +0000
Message-ID: <49502.c434548681@nixpkgs.nixlore.dev>
In-Reply-To: <49502@nixpkgs.nixlore.dev>
References: <49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49502#issuecomment-434548681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49502&attempt_id=b6c82ace-ddb0-45e3-a207-d8423aea91db)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/lib/libversion.0.dylib
-- Installing: /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/lib/libversion.dylib
-- Installing: /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/lib/libversion.a
-- Installing: /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/lib/pkgconfig/libversion.pc
-- Installing: /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/bin/version_compare
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/lib  /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1/bin
patching script interpreter paths in /nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1
/nix/store/88ah1mk9vv70wmivf3bkab1kimvmbx7q-libversion-2.8.1
```
