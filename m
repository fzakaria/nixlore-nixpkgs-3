From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.0 -> 0.10.2
Date: Sun, 03 Jun 2018 12:40:00 +0000
Message-ID: <41406.c394159644@nixpkgs.nixlore.dev>
In-Reply-To: <41406@nixpkgs.nixlore.dev>
References: <41406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41406#issuecomment-394159644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41406&attempt_id=fba9d309-ebf7-467c-a0e7-da40d2ef668b)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/lib/prosody/util/hashes.so
shrinking /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/lib  /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/bin
patching script interpreter paths in /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2
/nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/g4dvxs2rrn3jxng4dx1klgaw4z019zwb-lua-5.2.3/bin/lua"
/nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/g4dvxs2rrn3jxng4dx1klgaw4z019zwb-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2...
/nix/store/4zq2jyxyvh56cpl8ybv5k47hgz5ka5dh-prosody-0.10.2
```
