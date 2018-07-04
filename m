From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.0 -> 4.4.1
Date: Wed, 04 Jul 2018 04:55:00 +0000
Message-ID: <42980.c402362811@nixpkgs.nixlore.dev>
In-Reply-To: <42980@nixpkgs.nixlore.dev>
References: <42980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42980#issuecomment-402362811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42980&attempt_id=4260d352-8444-4245-b20f-764a840f2aaa)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/sbin/cmd.cgi
shrinking /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/sbin/avail.cgi
shrinking /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/sbin/archivejson.cgi
shrinking /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/bin/nagiostats
shrinking /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/bin/nagios
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/bin  /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/sbin
patching script interpreter paths in /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1
checking for references to /build in /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1...
moving /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/sbin/* to /nix/store/hlh0l5ambpkx4lqwcyf9cdaq81hzhwpy-nagios-4.4.1/bin
```
