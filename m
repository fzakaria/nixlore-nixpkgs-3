From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.0-rc4 -> 1.2.0-rc6
Date: Sun, 15 Jul 2018 22:17:02 +0000
Message-ID: <43584.c405122661@nixpkgs.nixlore.dev>
In-Reply-To: <43584@nixpkgs.nixlore.dev>
References: <43584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43584#issuecomment-405122661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43584&attempt_id=fc251dea-a518-4a86-baf5-2fcd45c37ace)

Attempted: lmms

Partial log (click to expand)
```
shrinking /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6/lib/lmms/libamplifier.so
shrinking /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6/bin/lmms
gzipping man pages under /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6/lib  /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6/bin
patching script interpreter paths in /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6
checking for references to /build in /nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6...
postPatchMkspecs
postPatchMkspecs
/nix/store/dvkd130fcq0idrf502jarfpd7zk704n6-lmms-1.2.0-rc6
```
