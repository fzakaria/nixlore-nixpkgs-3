From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.7.2 -> 0.8.0
Date: Thu, 08 Nov 2018 18:45:10 +0000
Message-ID: <49929.c437111392@nixpkgs.nixlore.dev>
In-Reply-To: <49929@nixpkgs.nixlore.dev>
References: <49929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49929#issuecomment-437111392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49929&attempt_id=780800d4-ae52-4ad2-b629-913f31a2131d)

Attempted: snapper

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/lib  /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/bin  /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/sbin
patching script interpreter paths in /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0
/nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/lib/pam_snapper/pam_snapper_homeconvert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/lib/pam_snapper/pam_snapper_useradd.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/lib/pam_snapper/pam_snapper_pamconfig.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/lib/pam_snapper/pam_snapper_userdel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0...
moving /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/sbin/* to /nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0/bin
/nix/store/6h6hrx53x7ix9mrh72hnkmz12yhs6chz-snapper-0.8.0
```
