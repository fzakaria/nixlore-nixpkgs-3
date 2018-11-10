From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.5 -> 1.2.6
Date: Sat, 10 Nov 2018 06:51:16 +0000
Message-ID: <50132.c437563241@nixpkgs.nixlore.dev>
In-Reply-To: <50132@nixpkgs.nixlore.dev>
References: <50132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50132#issuecomment-437563241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50132&attempt_id=3f7a9591-f335-4bcc-aab4-aae4382e2ae7)

Attempted: fwup

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c img2fwup '/nix/store/63ansadib69fslvsjx5pk8l78f0x6bfr-fwup-1.2.6/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.2.6.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.2.6.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/63ansadib69fslvsjx5pk8l78f0x6bfr-fwup-1.2.6/bin
patching script interpreter paths in /nix/store/63ansadib69fslvsjx5pk8l78f0x6bfr-fwup-1.2.6
/nix/store/63ansadib69fslvsjx5pk8l78f0x6bfr-fwup-1.2.6/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/63ansadib69fslvsjx5pk8l78f0x6bfr-fwup-1.2.6
```
