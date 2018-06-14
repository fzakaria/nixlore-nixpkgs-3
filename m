From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.21 -> 4.1.22
Date: Thu, 14 Jun 2018 07:44:46 +0000
Message-ID: <41979.c397203017@nixpkgs.nixlore.dev>
In-Reply-To: <41979@nixpkgs.nixlore.dev>
References: <41979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41979#issuecomment-397203017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41979&attempt_id=56dbd9d6-1f0c-414a-be80-866c378ac7fd)

Attempted: nsd

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/sbin
patching script interpreter paths in /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22
/nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
moving /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/sbin/* to /nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22/bin
/nix/store/as11riqafqxjcn1pw52w95l65yy7cmrs-nsd-4.1.22
```
