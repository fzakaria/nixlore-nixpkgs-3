From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.19 -> 4.1.20
Date: Wed, 28 Feb 2018 02:22:19 +0000
Message-ID: <35925.c369098692@nixpkgs.nixlore.dev>
In-Reply-To: <35925@nixpkgs.nixlore.dev>
References: <35925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35925#issuecomment-369098692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35925&attempt_id=fc52a1d8-b8e7-4333-8101-96661204ac8e)

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/sbin
patching script interpreter paths in /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20
/nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
moving /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/sbin/* to /nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20/bin
/nix/store/2dxh578q6bxmx7lxivlkcsrr3szplbry-nsd-4.1.20
```
