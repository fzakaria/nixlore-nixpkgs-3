From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.16 -> 2.17
Date: Wed, 27 Jun 2018 19:17:17 +0000
Message-ID: <42666.c400798367@nixpkgs.nixlore.dev>
In-Reply-To: <42666@nixpkgs.nixlore.dev>
References: <42666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42666#issuecomment-400798367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42666&attempt_id=8897b587-f396-4dba-9c4e-54f489518bbe)

Attempted: units

Partial log (click to expand)
```
  /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c units_cur_inst /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17/bin/`echo units_cur|sed 's,x,x,'`;fi
if test no = yes; then make install-mks; fi
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17/bin
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c units /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17/bin/`echo units|sed 's,x,x,'`
post-installation fixup
gzipping man pages under /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17/bin
patching script interpreter paths in /nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17
/nix/store/yvqd9h7l6ydavdpgkpi0x7pyg18fy0dl-units-2.17
```
