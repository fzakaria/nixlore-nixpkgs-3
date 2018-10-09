From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:31:03 +0000
Message-ID: <48123.c428359854@nixpkgs.nixlore.dev>
In-Reply-To: <48123@nixpkgs.nixlore.dev>
References: <48123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48123#issuecomment-428359854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48123&attempt_id=346c08fa-4d48-4343-96c6-cc97fee02cce)

Attempted: net_snmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/lib  /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/bin  /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/sbin
patching script interpreter paths in /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3
/nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/bin/net-snmp-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/bin/net-snmp-create-v3-user: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/bin/mib2c-update: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3...
moving /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/sbin/* to /nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3/bin
/nix/store/vhp1bm7bb1zjcklj7sjhyqa0yb150y4i-net-snmp-5.7.3
```
