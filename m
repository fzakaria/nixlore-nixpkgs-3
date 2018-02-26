From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstat: 0.03.04 -> 0.04.03
Date: Mon, 26 Feb 2018 06:48:47 +0000
Message-ID: <35637.c368406118@nixpkgs.nixlore.dev>
In-Reply-To: <35637@nixpkgs.nixlore.dev>
References: <35637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35637#issuecomment-368406118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35637&attempt_id=da986f7e-545d-4500-9bb4-1f075eb6c974)

Partial log (click to expand)
```
cp eventstat.8.gz /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03
shrinking /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03/bin/eventstat
gzipping man pages under /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03/bin
patching script interpreter paths in /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03
checking for references to /build in /nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03...
/nix/store/b19js4acky07dad0rfndcbwx2z3nzjmw-eventstat-0.04.03
```
