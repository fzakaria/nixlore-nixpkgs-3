From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: fix compilation on gcc8
Date: Wed, 16 May 2018 18:54:31 +0000
Message-ID: <40605.c389627847@nixpkgs.nixlore.dev>
In-Reply-To: <40605@nixpkgs.nixlore.dev>
References: <40605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40605#issuecomment-389627847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40605&attempt_id=8865e70e-10e0-47ca-b9ec-0fef835726d3)

Attempted: dhcp

Partial log (click to expand)
```
shrinking /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/sbin/dhclient
shrinking /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/sbin/dhcrelay
gzipping man pages under /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/share/man/
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/lib  /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/bin  /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/sbin
patching script interpreter paths in /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1
/nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1...
moving /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/sbin/* to /nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1/bin
/nix/store/ilb90xscijgnvlgnvjnj1mb46srh78mm-dhcp-4.3.6-P1
```
