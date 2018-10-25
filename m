From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aircrack-ng: 1.2 -> 1.4
Date: Thu, 25 Oct 2018 16:57:00 +0000
Message-ID: <49098.c433127729@nixpkgs.nixlore.dev>
In-Reply-To: <49098@nixpkgs.nixlore.dev>
References: <49098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49098#issuecomment-433127729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49098&attempt_id=b3d97f9f-14f9-4338-8c33-db28c90b374d)

Attempted: aircrack-ng

Partial log (click to expand)
```
shrinking /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin/airodump-ng
shrinking /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin/airbase-ng
gzipping man pages under /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/lib  /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/bin  /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin
patching script interpreter paths in /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4
/nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin/airmon-ng: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin/airodump-ng-oui-update: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4...
moving /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/sbin/* to /nix/store/5vyc9h0ax6n1k8645rnz62ih1grmabzf-aircrack-ng-1.4/bin
```
