From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various security issues
Date: Fri, 26 Oct 2018 13:28:11 +0000
Message-ID: <49150.c433407347@nixpkgs.nixlore.dev>
In-Reply-To: <49150@nixpkgs.nixlore.dev>
References: <49150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49150#issuecomment-433407347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49150&attempt_id=93a9fc6a-f222-4a2e-b102-80d4ea01e59a)

Attempted: taglib, yara

The following builds were skipped because they don't evaluate on x86_64-darwin: batik, kiwix, sddm

Partial log (click to expand)
```
-- Installing: /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/lib/libtag_c.0.0.0.dylib
-- Installing: /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/lib/libtag_c.0.dylib
-- Installing: /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/lib/libtag_c.dylib
-- Installing: /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/include/taglib/tag_c.h
-- Installing: /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/lib/pkgconfig/taglib_c.pc
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/lib  /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/bin
patching script interpreter paths in /nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1
/nix/store/cqk88hjbjx2xg8vp7bkmc7ldxh5ah1ds-taglib-1.11.1/bin/taglib-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
```
