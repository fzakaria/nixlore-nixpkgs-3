From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: 4.3.6-P1 -> 4.4.1
Date: Sun, 08 Apr 2018 04:36:11 +0000
Message-ID: <38588.c379519653@nixpkgs.nixlore.dev>
In-Reply-To: <38588@nixpkgs.nixlore.dev>
References: <38588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38588#issuecomment-379519653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38588&attempt_id=85873596-b8fa-41c0-b97e-63a946ec4462)

Attempted: dhcp

Partial log (click to expand)
```
shrinking /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/sbin/dhclient
shrinking /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/bin/omshell
gzipping man pages under /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/lib  /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/bin  /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/sbin
patching script interpreter paths in /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1
/nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1...
moving /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/sbin/* to /nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1/bin
/nix/store/2n4938clws3937g66b9ji8b8h84xnb1r-dhcp-4.4.1
```
