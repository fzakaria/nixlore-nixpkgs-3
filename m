From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.5 -> 17.11.6
Date: Thu, 17 May 2018 08:02:54 +0000
Message-ID: <40638.c389780462@nixpkgs.nixlore.dev>
In-Reply-To: <40638@nixpkgs.nixlore.dev>
References: <40638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40638#issuecomment-389780462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40638&attempt_id=f2d815a4-0bf0-48ba-b38f-20b97ad8dfe0)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6/lib  /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6/bin  /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6/sbin
patching script interpreter paths in /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6
checking for references to /build in /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6...
moving /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6/sbin/* to /nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/3k8p8180pxh3kj9x4wyw1a245kqgkynh-slurm-17.11.6-dev
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3k8p8180pxh3kj9x4wyw1a245kqgkynh-slurm-17.11.6-dev
checking for references to /build in /nix/store/3k8p8180pxh3kj9x4wyw1a245kqgkynh-slurm-17.11.6-dev...
/nix/store/vpciyp1dy1rsna21hxjsjay1pcjffyi7-slurm-17.11.6
```
