From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.10.2 -> 1.10.4
Date: Thu, 20 Sep 2018 23:54:03 +0000
Message-ID: <47078.c423370706@nixpkgs.nixlore.dev>
In-Reply-To: <47078@nixpkgs.nixlore.dev>
References: <47078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47078#issuecomment-423370706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47078&attempt_id=a25c368e-5983-44b4-9e85-b9aba7d858c4)

Attempted: jdupes

Partial log (click to expand)
```
install  -m 0644                jdupes.1 /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4/share/man/man1/jdupes.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4
shrinking /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4/bin/jdupes
gzipping man pages under /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4/bin
patching script interpreter paths in /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4
checking for references to /build in /nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4...
/nix/store/w5fi5wxfdw4c00ha033lk67nrlih2xyp-jdupes-1.10.4
```
