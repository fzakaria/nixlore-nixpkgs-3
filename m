From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: fix compilation on gcc8
Date: Wed, 16 May 2018 18:59:07 +0000
Message-ID: <40605.c389629227@nixpkgs.nixlore.dev>
In-Reply-To: <40605@nixpkgs.nixlore.dev>
References: <40605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40605#issuecomment-389629227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40605&attempt_id=40f1ac42-ed3c-4053-982c-8dd1d0af8570)

Attempted: dhcp

Partial log (click to expand)
```
shrinking /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/sbin/dhclient
shrinking /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/bin/omshell
gzipping man pages under /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/share/man/
strip is /nix/store/ks7k1wdljx2knaayzr528cwbj6v970km-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/lib  /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/bin  /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/sbin
patching script interpreter paths in /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1
/nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xdzakdwslnr0skxr9y6lr475c8sra4h1-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1...
moving /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/sbin/* to /nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1/bin
/nix/store/s4vd9nmaqma226a0rqckivs3nslp169h-dhcp-4.3.6-P1
```
