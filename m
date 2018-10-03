From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.2 -> 3.1.3
Date: Wed, 03 Oct 2018 15:29:45 +0000
Message-ID: <47771.c426681001@nixpkgs.nixlore.dev>
In-Reply-To: <47771@nixpkgs.nixlore.dev>
References: <47771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47771#issuecomment-426681001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47771&attempt_id=e603f724-2c4a-430d-8cae-c52122843bde)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/ialarms: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/ifirewall: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/ireset: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/igetevent: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/iuser: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/isensor: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3...
moving /nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/sbin/* to /nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/bin
moving /nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/lib64/* to /nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3/lib
/nix/store/pg2n3lkhfwn34kgv349x1h3xngziysb0-ipmiutil-3.1.3
```
