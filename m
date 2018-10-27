From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libversion: 2.6.0 -> 2.7.0
Date: Sat, 27 Oct 2018 12:31:03 +0000
Message-ID: <49244.c433616358@nixpkgs.nixlore.dev>
In-Reply-To: <49244@nixpkgs.nixlore.dev>
References: <49244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49244#issuecomment-433616358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49244&attempt_id=9aa2adc5-a8d9-4c66-aec4-4b99115f9690)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/lib/libversion.0.dylib
-- Installing: /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/lib/libversion.dylib
-- Installing: /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/lib/libversion.a
-- Installing: /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/lib/pkgconfig/libversion.pc
-- Installing: /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/bin/version_compare
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/lib  /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0/bin
patching script interpreter paths in /nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0
/nix/store/f6hq1nhn90l6azkv27r5lpp8lk7q9zm9-libversion-2.7.0
```
