From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.1 -> 4.4.2
Date: Fri, 24 Aug 2018 08:23:14 +0000
Message-ID: <45558.c415689356@nixpkgs.nixlore.dev>
In-Reply-To: <45558@nixpkgs.nixlore.dev>
References: <45558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45558#issuecomment-415689356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45558&attempt_id=12f4c334-fd73-47d9-941d-255f66294bbf)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/sbin/cmd.cgi
shrinking /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/sbin/avail.cgi
shrinking /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/sbin/archivejson.cgi
shrinking /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/bin/nagiostats
shrinking /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/bin/nagios
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/bin  /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/sbin
patching script interpreter paths in /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2
checking for references to /build in /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2...
moving /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/sbin/* to /nix/store/8qa82z8isv6rr8hxc9c42gc3v2x8f6hk-nagios-4.4.2/bin
```
