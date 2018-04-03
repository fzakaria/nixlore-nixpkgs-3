From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: disable parallel building
Date: Tue, 03 Apr 2018 11:31:02 +0000
Message-ID: <38381.c378218264@nixpkgs.nixlore.dev>
In-Reply-To: <38381@nixpkgs.nixlore.dev>
References: <38381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38381#issuecomment-378218264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38381&attempt_id=f5819757-91fe-4085-b4ce-5352df5d0aac)

Attempted: mailutils

Partial log (click to expand)
```
shrinking /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/sbin/maidag
shrinking /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/sbin/comsatd
gzipping man pages under /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/lib  /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/bin  /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/sbin
patching script interpreter paths in /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2
/nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/bin/mailutils-config: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/bin/guimb: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2...
moving /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/sbin/* to /nix/store/c5c6wvynzbhrsq4qb7vsrfm9vjkg514y-mailutils-3.2/bin
```
