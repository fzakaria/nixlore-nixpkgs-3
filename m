From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.7.9 -> 1.8.0
Date: Sun, 14 Oct 2018 02:21:53 +0000
Message-ID: <48363.c429590753@nixpkgs.nixlore.dev>
In-Reply-To: <48363@nixpkgs.nixlore.dev>
References: <48363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48363#issuecomment-429590753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48363&attempt_id=9bd43c09-4872-4fc1-ae2b-cf64a8d1837d)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/bin/rspamd
shrinking /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/bin/rspamadm
shrinking /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/bin/rspamc
gzipping man pages under /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/lib  /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/bin
patching script interpreter paths in /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0
/nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/z8k8j91ph8qczl10rwcfh2pyfisxyna7-rspamd-1.8.0...
```
