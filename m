From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.5.0 -> 3.5.1
Date: Fri, 07 Sep 2018 04:57:41 +0000
Message-ID: <46276.c419322853@nixpkgs.nixlore.dev>
In-Reply-To: <46276@nixpkgs.nixlore.dev>
References: <46276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46276#issuecomment-419322853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46276&attempt_id=14a88f91-75c7-4592-b6fb-dc3f9c4242bb)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/zd_extra.pk3 contains 132 files (updated 132)
[100%] Built target zd_extra_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1
shrinking /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1/lib/gzdoom/gzdoom
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1/lib  /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1/bin
patching script interpreter paths in /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1
checking for references to /build in /nix/store/n549r36cv26ag4c0jxwggisnashm76m5-gzdoom-3.5.1...
```
