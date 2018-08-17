From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.0.17 -> 4.0.18
Date: Fri, 17 Aug 2018 10:54:56 +0000
Message-ID: <45236.c413830158@nixpkgs.nixlore.dev>
In-Reply-To: <45236@nixpkgs.nixlore.dev>
References: <45236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45236#issuecomment-413830158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45236&attempt_id=09dcc3c4-dba6-4f4e-868c-84e742273cbc)

Attempted: fldigi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18
shrinking /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18/bin/fldigi
shrinking /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18/bin/flarq
gzipping man pages under /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18/bin
patching script interpreter paths in /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18
checking for references to /build in /nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18...
/nix/store/j9pddsf3m15lcp088k3x74y7a4hncdi7-fldigi-4.0.18
```
