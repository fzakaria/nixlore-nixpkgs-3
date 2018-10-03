From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.24 -> 4.1.25
Date: Wed, 03 Oct 2018 13:15:46 +0000
Message-ID: <47755.c426633185@nixpkgs.nixlore.dev>
In-Reply-To: <47755@nixpkgs.nixlore.dev>
References: <47755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47755#issuecomment-426633185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47755&attempt_id=338c3fad-ed98-461c-8f8e-fb7fb343085a)

Attempted: nsd

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/sbin
patching script interpreter paths in /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25
/nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
moving /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/sbin/* to /nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25/bin
/nix/store/jvpcfcz79ndcbgz4fr490wwkkbprjvfj-nsd-4.1.25
```
