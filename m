From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.97
Date: Fri, 07 Sep 2018 05:55:56 +0000
Message-ID: <46284.c419331306@nixpkgs.nixlore.dev>
In-Reply-To: <46284@nixpkgs.nixlore.dev>
References: <46284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46284#issuecomment-419331306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46284&attempt_id=3915be2c-df08-46c4-b5fe-e9114a6ff773)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/bin/tdspool
shrinking /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/bin/datacopy
shrinking /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/bin/bsqldb
gzipping man pages under /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/lib  /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/bin
patching script interpreter paths in /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97
/nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97...
/nix/store/kkyqcdq76hradrw800446n36yj5iy8z5-freetds-1.00.97
```
