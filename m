From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32.1 -> 2.33
Date: Tue, 06 Nov 2018 23:02:33 +0000
Message-ID: <49842.c436441300@nixpkgs.nixlore.dev>
In-Reply-To: <49842@nixpkgs.nixlore.dev>
References: <49842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49842#issuecomment-436441300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49842&attempt_id=1fff0a63-a542-45e2-8742-7a2260892d4d)

Attempted: utillinux

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w5aa07g7zri2jqz4wixiwkdx34jdnlh2-util-linux-2.33/lib
patching script interpreter paths in /nix/store/w5aa07g7zri2jqz4wixiwkdx34jdnlh2-util-linux-2.33
/nix/store/w5aa07g7zri2jqz4wixiwkdx34jdnlh2-util-linux-2.33/share/doc/util-linux/getopt/getopt-parse.bash: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/w5aa07g7zri2jqz4wixiwkdx34jdnlh2-util-linux-2.33...
shrinking RPATHs of ELF executables and libraries in /nix/store/kym6s7wliq052h368igvx63ifzqxipaq-util-linux-2.33-man
gzipping man pages under /nix/store/kym6s7wliq052h368igvx63ifzqxipaq-util-linux-2.33-man/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kym6s7wliq052h368igvx63ifzqxipaq-util-linux-2.33-man
checking for references to /build in /nix/store/kym6s7wliq052h368igvx63ifzqxipaq-util-linux-2.33-man...
/nix/store/9g596yxd3643i23ki7hh2s77s8ljibi4-util-linux-2.33-bin
```
