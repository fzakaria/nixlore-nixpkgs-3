From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.4 -> 0.7.5
Date: Mon, 30 Apr 2018 21:53:11 +0000
Message-ID: <39759.c385540180@nixpkgs.nixlore.dev>
In-Reply-To: <39759@nixpkgs.nixlore.dev>
References: <39759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39759#issuecomment-385540180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39759&attempt_id=096817ff-acd1-4d70-af1b-f833319c1680)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 dict/pl /nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5/share/mwic/dict/pl
# manual page:
install -p -D -m644 doc/mwic.1 /nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5/share/man/man1/mwic.1
post-installation fixup
gzipping man pages under /nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5/bin
patching script interpreter paths in /nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5
/nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/drw2laxm5hysp72fq54p449v9v32gn4a-mwic-0.7.5
```
