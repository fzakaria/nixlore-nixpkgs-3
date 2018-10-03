From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 160 -> 161
Date: Wed, 03 Oct 2018 15:17:37 +0000
Message-ID: <47768.c426676314@nixpkgs.nixlore.dev>
In-Reply-To: <47768@nixpkgs.nixlore.dev>
References: <47768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47768#issuecomment-426676314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47768&attempt_id=127e89e4-5c10-4596-90cf-86284fbb622d)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/page-error-post-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/page-error-pre-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161...
moving /nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/sbin/* to /nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161/bin
/nix/store/3cfp7kmk6l6cpsd7y37w86x9bx2aghrp-mcelog-161
```
