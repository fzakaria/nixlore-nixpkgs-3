From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180707 -> 20180815
Date: Fri, 17 Aug 2018 13:44:07 +0000
Message-ID: <45259.c413870456@nixpkgs.nixlore.dev>
In-Reply-To: <45259@nixpkgs.nixlore.dev>
References: <45259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45259#issuecomment-413870456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45259&attempt_id=d88b1894-4670-4d5d-9fe2-960cb3395a75)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815/bin
patching script interpreter paths in /nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815
/nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815...
/nix/store/9f094sgqbg3pl9azikqzplq7fi5g0n7c-chirp-daily-20180815
```
