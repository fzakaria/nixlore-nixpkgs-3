From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat: 1.2.8 -> 1.3.0
Date: Sat, 15 Sep 2018 09:00:09 +0000
Message-ID: <46689.c421542645@nixpkgs.nixlore.dev>
In-Reply-To: <46689@nixpkgs.nixlore.dev>
References: <46689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46689#issuecomment-421542645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46689&attempt_id=d8c56002-3b28-4afe-9636-e54a554dcac0)

Attempted: exfat

Partial log (click to expand)
```
shrinking /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/sbin/mount.exfat-fuse
shrinking /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/sbin/exfatfsck
shrinking /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/sbin/dumpexfat
gzipping man pages under /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/sbin
patching script interpreter paths in /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0
checking for references to /build in /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0...
moving /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/sbin/* to /nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0/bin
/nix/store/s3hcmsfl1ajqm1rxfvlbyda5c8b55m5n-exfat-1.3.0
```
