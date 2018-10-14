From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.57 -> 21.58
Date: Sun, 14 Oct 2018 15:22:30 +0000
Message-ID: <48416.c429635187@nixpkgs.nixlore.dev>
In-Reply-To: <48416@nixpkgs.nixlore.dev>
References: <48416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48416#issuecomment-429635187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48416&attempt_id=fe5263f0-f530-4e2d-a331-af63f259432c)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin/mk_isdnhwdb
shrinking /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin/check_hd
shrinking /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin/hwinfo
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/lib  /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin
patching script interpreter paths in /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58
/nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58...
/nix/store/cifrhx7lh8vfbwia7hc2qdy8ixj2iayd-hwinfo-21.58
```
