From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-18.03] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 05:56:56 +0000
Message-ID: <39668.c385228075@nixpkgs.nixlore.dev>
In-Reply-To: <39668@nixpkgs.nixlore.dev>
References: <39668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39668#issuecomment-385228075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39668&attempt_id=8a970a96-b1ad-4871-b002-093ba5bfc55e)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3/lib  /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3/bin  /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3/sbin
patching script interpreter paths in /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3
checking for references to /build in /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3...
moving /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3/sbin/* to /nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/4l8vygk7ik27yi6nwqyjcgg99sw3b311-slurm-17.11.3-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4l8vygk7ik27yi6nwqyjcgg99sw3b311-slurm-17.11.3-dev
checking for references to /build in /nix/store/4l8vygk7ik27yi6nwqyjcgg99sw3b311-slurm-17.11.3-dev...
/nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3
```
