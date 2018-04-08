From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: 4.3.6-P1 -> 4.4.1
Date: Sun, 08 Apr 2018 04:12:35 +0000
Message-ID: <38588.c379518770@nixpkgs.nixlore.dev>
In-Reply-To: <38588@nixpkgs.nixlore.dev>
References: <38588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38588#issuecomment-379518770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38588&attempt_id=57a63a8b-aa87-4a36-a7b0-c9bf43a3445a)

Attempted: dhcp

Partial log (click to expand)
```
shrinking /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin/dhclient
shrinking /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin/dhcrelay
shrinking /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin/dhcpd
gzipping man pages under /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/lib  /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/bin  /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin
patching script interpreter paths in /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1
/nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1...
moving /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/sbin/* to /nix/store/14qqx9mv250zq3px59r08w5j3p6b8qvs-dhcp-4.4.1/bin
```
