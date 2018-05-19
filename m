From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Few fixes for Prosody service
Date: Sat, 19 May 2018 02:46:36 +0000
Message-ID: <40302.c390373066@nixpkgs.nixlore.dev>
In-Reply-To: <40302@nixpkgs.nixlore.dev>
References: <40302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40302#issuecomment-390373066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40302&attempt_id=f33c0fbc-c674-42a4-8cea-08cb25e0ff9d)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/lib/prosody/util/ringbuffer.so
shrinking /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/lib/prosody/util/table.so
gzipping man pages under /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/lib  /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/bin
patching script interpreter paths in /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1
/nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/4065mlb9qby6l8s8z5p2c2n93bp9lckj-lua-5.1.5/bin/lua"
/nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/4065mlb9qby6l8s8z5p2c2n93bp9lckj-lua-5.1.5/bin/lua"
checking for references to /build in /nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1...
/nix/store/1q5digvacclwn644y31k22lcbvs00w7d-prosody-0.10.1
```
