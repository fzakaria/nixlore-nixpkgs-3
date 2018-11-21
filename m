From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Misc fixes
Date: Wed, 21 Nov 2018 07:19:47 +0000
Message-ID: <50867.c440562361@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867#issuecomment-440562361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50867&attempt_id=45190e43-828f-4b46-9822-6fd68b1c5469)

Attempted: ao, fontconfig, libtirpc, mdbtools, nspr

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/636q6gjnpjbd4m2dk2mmx3llj72nxwxq-libfive-2018-07-01/lib  /nix/store/636q6gjnpjbd4m2dk2mmx3llj72nxwxq-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/636q6gjnpjbd4m2dk2mmx3llj72nxwxq-libfive-2018-07-01
checking for references to /build in /nix/store/636q6gjnpjbd4m2dk2mmx3llj72nxwxq-libfive-2018-07-01...
postPatchMkspecs
/nix/store/636q6gjnpjbd4m2dk2mmx3llj72nxwxq-libfive-2018-07-01
/nix/store/r1pz9bz46aqk96fcyp6qfr05xnlr9p6z-fontconfig-2.12.6-bin
/nix/store/0issw3cqsq3cmvqradi2fcxnxlcgr1yl-libtirpc-1.1.4
/nix/store/5rdr3ygrq0iwnyjicgypy56ik8fg88aw-mdbtools-0.7.1
/nix/store/km1nxjwxybqrghqjffi1snxygbspwb1d-nspr-4.20
```
