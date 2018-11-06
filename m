From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: 0.9.3 -> 0.9.4
Date: Tue, 06 Nov 2018 06:41:32 +0000
Message-ID: <49816.c436147259@nixpkgs.nixlore.dev>
In-Reply-To: <49816@nixpkgs.nixlore.dev>
References: <49816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49816#issuecomment-436147259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49816&attempt_id=da2433ff-5108-4b0b-8033-0cab2e6b4d56)

Attempted: plymouth

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4
stripping (with command strip and flags -S) in /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/lib  /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/bin  /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/sbin
patching script interpreter paths in /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4
/nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/lib/plymouth/plymouth-update-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/lib/plymouth/plymouth-generate-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/lib/plymouth/plymouth-populate-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/sbin/plymouth-set-default-theme: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4...
moving /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/sbin/* to /nix/store/59x37f5a1n0ckgh2kjla336z6hh89nk7-plymouth-0.9.4/bin
```
