From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Tue, 02 Oct 2018 03:14:59 +0000
Message-ID: <47166.c426134618@nixpkgs.nixlore.dev>
In-Reply-To: <47166@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#issuecomment-426134618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47166&attempt_id=5f49a7cf-bc5c-462b-a899-0056975c9af9)

Attempted: icr, scry, shards

The following builds were skipped because they don't evaluate on x86_64-linux: build, build

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr
shrinking /nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr/bin/icr
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr/bin
patching script interpreter paths in /nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr
checking for references to /build in /nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr...
/nix/store/8nc5sb2254lkm2flsa24y2mjh64w0zcw-icr
/nix/store/mqkxkaa0j0qrvhh1a79yzm8rlwqdmrjp-scry
/nix/store/4d14p3r7kkmj0wxli45v82ai22b7s57i-shards-0.8.1
```
