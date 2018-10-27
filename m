From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.98 -> 0.99
Date: Sat, 27 Oct 2018 10:19:51 +0000
Message-ID: <49209.c433608630@nixpkgs.nixlore.dev>
In-Reply-To: <49209@nixpkgs.nixlore.dev>
References: <49209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49209#issuecomment-433608630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49209&attempt_id=bd0a4936-94c3-4b00-b1c7-b43af95711ce)

Attempted: openiscsi

Partial log (click to expand)
```
shrinking /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/sbin/iscsid
shrinking /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/sbin/iscsi-iname
gzipping man pages under /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/sbin
patching script interpreter paths in /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9
/nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/sbin/iscsi_discovery: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9...
moving /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/sbin/* to /nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9/bin
/nix/store/b53jk96xbw5wvia6bv72qbhkas4dl1g9-open-iscsi-2.0-873-4c1f2d9
```
