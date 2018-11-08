From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.73 -> 1.0.74
Date: Thu, 08 Nov 2018 19:14:27 +0000
Message-ID: <49932.c437121102@nixpkgs.nixlore.dev>
In-Reply-To: <49932@nixpkgs.nixlore.dev>
References: <49932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49932#issuecomment-437121102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49932&attempt_id=4945d70a-27ba-46e2-8897-dddb2b64a724)

Attempted: tgt

Partial log (click to expand)
```
shrinking /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/sbin/tgtadm
shrinking /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/sbin/tgtimg
gzipping man pages under /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/sbin
patching script interpreter paths in /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74
/nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/sbin/tgt-setup-lun: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74...
moving /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/sbin/* to /nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74/bin
/nix/store/v0b4gasmb5mszyblgfah2m4q2j0pkpky-tgt-1.0.74
```
