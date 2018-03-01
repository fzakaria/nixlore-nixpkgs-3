From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Thu, 01 Mar 2018 15:40:08 +0000
Message-ID: <33620.c369631819@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-369631819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=b2648b94-3ec0-470d-a3c6-d1ad9251eb0b)

Partial log (click to expand)
```
shrinking /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/sbin/dhclient
shrinking /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/bin/omshell
gzipping man pages under /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/lib  /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/bin  /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/sbin
patching script interpreter paths in /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1
/nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/j6w0s3b8xvbhknn4fnw09l13cc70xrb4-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1...
moving /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/sbin/* to /nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1/bin
/nix/store/7dim62wqiacpyd27pkiv9qqzhiqdnfxz-dhcp-4.3.6-P1
```
