From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte-ng: don't run configure as part of autogen, since it runs w/o args
Date: Wed, 20 Dec 2017 21:19:38 +0000
Message-ID: <32910.r84900590@nixpkgs.nixlore.dev>
In-Reply-To: <32910@nixpkgs.nixlore.dev>
References: <32910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32910#pullrequestreview-84900590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13
shrinking /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13/bin/.termite-wrapped
gzipping man pages under /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13/share/man/
stripping (with flags -S) in /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13/bin
patching script interpreter paths in /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13
checking for references to /build in /nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/0bw5c4waafv63k7i2kvddrj992v4dz2g-termite-13-terminfo
patching script interpreter paths in /nix/store/0bw5c4waafv63k7i2kvddrj992v4dz2g-termite-13-terminfo
checking for references to /build in /nix/store/0bw5c4waafv63k7i2kvddrj992v4dz2g-termite-13-terminfo...
/nix/store/z1fr1zdkxqi5vvcpb43czv0rfcfingf0-termite-13
```
