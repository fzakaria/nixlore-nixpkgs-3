From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsyncd: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 22:07:23 +0000
Message-ID: <44770.c411568646@nixpkgs.nixlore.dev>
In-Reply-To: <44770@nixpkgs.nixlore.dev>
References: <44770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44770#issuecomment-411568646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44770&attempt_id=96953a61-08fe-413e-81f4-ebf50661e83f)

Attempted: lsyncd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3/man to /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3
shrinking /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3/bin/lsyncd
gzipping man pages under /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3/bin 
patching script interpreter paths in /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3
checking for references to /tmp/nix-build-lsyncd-2.2.3.drv-0 in /nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3...
/nix/store/pyxlvpgwyjxcbxfmb95swq5n0s8vcg43-lsyncd-2.2.3
```
