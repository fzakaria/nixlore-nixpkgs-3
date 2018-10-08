From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Mon, 08 Oct 2018 01:54:39 +0000
Message-ID: <47067.c427705861@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-427705861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47067&attempt_id=9f1df36f-3e3e-4ede-ae34-fc989fb12c25)

Attempted: plan9port

Partial log (click to expand)
```
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/bin/kill: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/INSTALL: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/lib/git/commit-msg.hook: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/configure: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/dist/isum: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/dist/addsrclinks: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/dist/fixurls: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20/plan9/dist/buildmk: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20...
/nix/store/dh0afmlvyayc7cil4ccwqqsq1qm8396w-plan9port-2018-09-20
```
