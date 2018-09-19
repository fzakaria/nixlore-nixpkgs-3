From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: (??) -> v1.12, cleanup
Date: Wed, 19 Sep 2018 19:58:14 +0000
Message-ID: <46913.c422937808@nixpkgs.nixlore.dev>
In-Reply-To: <46913@nixpkgs.nixlore.dev>
References: <46913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46913#issuecomment-422937808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46913&attempt_id=a5364c52-e612-4a7c-903e-d6ec53a54675)

Attempted: pahole

Partial log (click to expand)
```
shrinking /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/bin/syscse
shrinking /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/lib/libdwarves_reorganize.so.1.0.0
shrinking /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/lib/libdwarves.so.1.0.0
shrinking /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/lib/libdwarves_emit.so.1.0.0
gzipping man pages under /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/lib  /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12/bin
patching script interpreter paths in /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12
checking for references to /build in /nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12...
/nix/store/09gm23dc8hixwxplx02lzx9ik64dh74x-pahole-1.12
```
