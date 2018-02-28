From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.2.4 -> 4.3.4
Date: Wed, 28 Feb 2018 07:47:58 +0000
Message-ID: <35913.c369149909@nixpkgs.nixlore.dev>
In-Reply-To: <35913@nixpkgs.nixlore.dev>
References: <35913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35913#issuecomment-369149909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35913&attempt_id=b45c4822-4108-446f-87aa-e4ddfa74fa02)

Partial log (click to expand)
```
shrinking /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/sbin/cmd.cgi
shrinking /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/sbin/avail.cgi
shrinking /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/sbin/archivejson.cgi
shrinking /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/bin/nagiostats
shrinking /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/bin/nagios
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/bin  /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/sbin
patching script interpreter paths in /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4
checking for references to /build in /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4...
moving /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/sbin/* to /nix/store/qddg9ld298d3v99h7r45xack3ipi9bar-nagios-4.3.4/bin
```
