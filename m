From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: 3.16.0 -> 3.17.0
Date: Fri, 24 Aug 2018 18:31:59 +0000
Message-ID: <45600.c415844721@nixpkgs.nixlore.dev>
In-Reply-To: <45600@nixpkgs.nixlore.dev>
References: <45600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45600#issuecomment-415844721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45600&attempt_id=5ea9632f-2d38-43fb-8f5d-e8df8a051e6d)

Attempted: claws-mail

Partial log (click to expand)
```
gzipping man pages under /nix/store/drpxqjdw7kkccmb05rf3kck5nj4sf3pf-claws-mail-3.17.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/drpxqjdw7kkccmb05rf3kck5nj4sf3pf-claws-mail-3.17.0/lib  /nix/store/drpxqjdw7kkccmb05rf3kck5nj4sf3pf-claws-mail-3.17.0/bin
patching script interpreter paths in /nix/store/drpxqjdw7kkccmb05rf3kck5nj4sf3pf-claws-mail-3.17.0
checking for references to /build in /nix/store/drpxqjdw7kkccmb05rf3kck5nj4sf3pf-claws-mail-3.17.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/s27v9w7n40s9nkj5gfsnzp6fpd5z8i51-claws-mail-3.17.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s27v9w7n40s9nkj5gfsnzp6fpd5z8i51-claws-mail-3.17.0-dev/lib
patching script interpreter paths in /nix/store/s27v9w7n40s9nkj5gfsnzp6fpd5z8i51-claws-mail-3.17.0-dev
checking for references to /build in /nix/store/s27v9w7n40s9nkj5gfsnzp6fpd5z8i51-claws-mail-3.17.0-dev...
```
