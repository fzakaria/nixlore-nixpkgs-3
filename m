From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.34 -> 1.0.35, 1.1pre16 -> 1.1pre17 (security update)
Date: Mon, 08 Oct 2018 15:07:27 +0000
Message-ID: <48050.c427871101@nixpkgs.nixlore.dev>
In-Reply-To: <48050@nixpkgs.nixlore.dev>
References: <48050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48050#issuecomment-427871101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48050&attempt_id=4f96dd67-b557-4ee6-a269-e526c86f2dda)

Attempted: tinc, tinc_pre

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rnhf9i5m351mbl6zanpf4ysxqi5q9f35-tinc-1.1pre17/sbin
patching script interpreter paths in /nix/store/rnhf9i5m351mbl6zanpf4ysxqi5q9f35-tinc-1.1pre17
moving /nix/store/rnhf9i5m351mbl6zanpf4ysxqi5q9f35-tinc-1.1pre17/sbin/* to /nix/store/rnhf9i5m351mbl6zanpf4ysxqi5q9f35-tinc-1.1pre17/bin
gzipping man pages under /nix/store/wva383q83r030b6nfwyha1q75f83pn0c-tinc-1.1pre17-man/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wva383q83r030b6nfwyha1q75f83pn0c-tinc-1.1pre17-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vyg73ajc72g9lqb95zli222gg4qzzfjy-tinc-1.1pre17-info
/nix/store/7k94r0xamv6mfbs3ahsprqxwh5hbz9b1-tinc-1.0.35
/nix/store/rnhf9i5m351mbl6zanpf4ysxqi5q9f35-tinc-1.1pre17
```
