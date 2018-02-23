From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Fri, 23 Feb 2018 17:20:13 +0000
Message-ID: <33620.c368076929@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368076929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=8c7c7951-2fce-4e86-8c78-5bc65d8a8d6f)

Partial log (click to expand)
```
shrinking /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/sbin/dhclient
shrinking /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/bin/omshell
gzipping man pages under /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/lib  /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/bin  /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/sbin
patching script interpreter paths in /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6
/nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i1cyp6w6dfj20c24w2jwwhyl825xr9qh-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6...
moving /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/sbin/* to /nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6/bin
/nix/store/pxw4mypj487wd530b9ryv18d60q36f6a-dhcp-4.3.6
```
