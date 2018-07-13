From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:20:33 +0000
Message-ID: <43457.c404714032@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404714032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=0a462e37-b317-4850-825b-5a53b20a9236)

Attempted: pkgsMusl.abc-verifier

Partial log (click to expand)
```
[100%] Built target abc
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08
shrinking /nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08/bin/abc
strip is /nix/store/5ihkpxfwb2s4k92pdl82pg9k7dbr99k6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08/bin
patching script interpreter paths in /nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08
checking for references to /build in /nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08...
/nix/store/k1yjyiqq46wpr749kkyjx84r1mq8c9sn-abc-verifier-2018-07-08
```
