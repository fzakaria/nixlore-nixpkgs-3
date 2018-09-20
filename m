From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 4.0 -> 4.1
Date: Thu, 20 Sep 2018 20:58:19 +0000
Message-ID: <47054.c423330958@nixpkgs.nixlore.dev>
In-Reply-To: <47054@nixpkgs.nixlore.dev>
References: <47054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47054#issuecomment-423330958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47054&attempt_id=7cb323aa-bcf2-4c6f-8f25-ad0f2f8b6e01)

Attempted: fping

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1
shrinking /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1/sbin/fping
gzipping man pages under /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1/sbin
patching script interpreter paths in /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1
checking for references to /build in /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1...
moving /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1/sbin/* to /nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1/bin
/nix/store/439aqdpazlh54svvg24fvnxnh4mbsxs4-fping-4.1
```
