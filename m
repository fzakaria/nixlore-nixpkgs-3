From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.3.4 -> 4.4.0
Date: Sun, 24 Jun 2018 03:24:35 +0000
Message-ID: <42478.c399725951@nixpkgs.nixlore.dev>
In-Reply-To: <42478@nixpkgs.nixlore.dev>
References: <42478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42478#issuecomment-399725951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42478&attempt_id=e9f5a70b-8c34-40e8-8cbb-9b7a3d761a7e)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/sbin/cmd.cgi
shrinking /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/sbin/avail.cgi
shrinking /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/sbin/archivejson.cgi
shrinking /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/bin/nagiostats
shrinking /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/bin/nagios
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/bin  /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/sbin
patching script interpreter paths in /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0
checking for references to /build in /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0...
moving /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/sbin/* to /nix/store/z0ivxyh2fhf572ybfszi4972xccsnvnk-nagios-4.4.0/bin
```
