From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.5.0 -> 0.7.2
Date: Sat, 27 Oct 2018 00:24:24 +0000
Message-ID: <49201.c433575279@nixpkgs.nixlore.dev>
In-Reply-To: <49201@nixpkgs.nixlore.dev>
References: <49201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49201#issuecomment-433575279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49201&attempt_id=0eb625f1-9aff-45c9-9eaa-9dd6d842d646)

Attempted: snapper

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/lib  /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/bin  /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/sbin
patching script interpreter paths in /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2
/nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/lib/pam_snapper/pam_snapper_userdel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/lib/pam_snapper/pam_snapper_pamconfig.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/lib/pam_snapper/pam_snapper_homeconvert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/lib/pam_snapper/pam_snapper_useradd.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2...
moving /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/sbin/* to /nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2/bin
/nix/store/h61af1cdp7jgfbw436kvvvk94j123hg9-snapper-0.7.2
```
