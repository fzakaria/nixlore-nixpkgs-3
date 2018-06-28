From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.5 -> 0.9.0
Date: Thu, 28 Jun 2018 01:43:11 +0000
Message-ID: <42694.c400884037@nixpkgs.nixlore.dev>
In-Reply-To: <42694@nixpkgs.nixlore.dev>
References: <42694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42694#issuecomment-400884037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42694&attempt_id=fea135a5-7290-4e7e-8dac-86fd83647f5c)

Attempted: nftables

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0
shrinking /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/lib/libnftables.so.0.0.0
shrinking /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/sbin/nft
gzipping man pages under /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/lib  /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/sbin
patching script interpreter paths in /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0
checking for references to /build in /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0...
moving /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/sbin/* to /nix/store/dsjhy8fws8j0awprkf894mrl2rz6a53q-nftables-0.9.0/bin
```
