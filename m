From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Sat, 13 Oct 2018 13:58:08 +0000
Message-ID: <46257.c429544176@nixpkgs.nixlore.dev>
In-Reply-To: <46257@nixpkgs.nixlore.dev>
References: <46257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46257#issuecomment-429544176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46257&attempt_id=aa408ba3-3075-477e-bb11-97f5124bd83d)

Attempted: opendkim

Partial log (click to expand)
```
shrinking /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin/opendkim
shrinking /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin/opendkim-genzone
shrinking /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin/opendkim-testmsg
gzipping man pages under /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/lib  /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin
patching script interpreter paths in /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3
/nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin/.opendkim-genkey-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3...
moving /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/sbin/* to /nix/store/vgsnvmnvasqlnhghmn26rz080vv2y2zc-opendkim-2.10.3/bin
```
