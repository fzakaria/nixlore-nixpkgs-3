From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 19:58:24 +0000
Message-ID: <47156.c423769287@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423769287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=cd923544-ef15-40e1-be77-470d46179617)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/lib/prosody/util/hashes.so
shrinking /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/lib  /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/bin
patching script interpreter paths in /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2
/nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/g5d2jki3nmpq2mksf8k5psnbs9f0mrfd-lua-5.2.4/bin/lua"
/nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/g5d2jki3nmpq2mksf8k5psnbs9f0mrfd-lua-5.2.4/bin/lua"
checking for references to /build in /nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2...
/nix/store/gg5fagb44rk5giq7w1isj96i13nddiii-prosody-0.10.2
```
