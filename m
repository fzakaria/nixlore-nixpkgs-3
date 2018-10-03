From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.7 -> 4.4.8
Date: Wed, 03 Oct 2018 21:31:34 +0000
Message-ID: <47816.c426810881@nixpkgs.nixlore.dev>
In-Reply-To: <47816@nixpkgs.nixlore.dev>
References: <47816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47816#issuecomment-426810881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47816&attempt_id=a8fb2dc2-8824-4b10-a84e-06486d8b3fa9)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/libexec/beid-askaccess
shrinking /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/bin/.eid-viewer-wrapped
shrinking /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/lib/libeidviewer.so.0.1.0
shrinking /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/lib  /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/libexec  /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/bin
patching script interpreter paths in /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8
/nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q53mrny1afx353765kv3bv7c7ffnc1iv-eid-mw-4.4.8...
```
