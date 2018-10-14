From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.09.16 -> 18.10.08
Date: Sun, 14 Oct 2018 03:20:33 +0000
Message-ID: <48370.c429593206@nixpkgs.nixlore.dev>
In-Reply-To: <48370@nixpkgs.nixlore.dev>
References: <48370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48370#issuecomment-429593206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48370&attempt_id=2933d11b-63f4-45a8-b2b6-00f5106b2ded)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08
shrinking /nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08/bin/.shotcut-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08/bin
patching script interpreter paths in /nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08
/nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/kxddz94c1s0k2q0bc5w9s4k0iy45gcqy-shotcut-18.10.08
```
