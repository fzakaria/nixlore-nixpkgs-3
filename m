From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Sun, 14 Oct 2018 01:10:44 +0000
Message-ID: <48354.c429588058@nixpkgs.nixlore.dev>
In-Reply-To: <48354@nixpkgs.nixlore.dev>
References: <48354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48354#issuecomment-429588058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48354&attempt_id=eb6f9cbf-efdf-43cf-9ac2-5d8005f27812)

Attempted: valgrind

Partial log (click to expand)
```
/nix/store/yc70dwxsr080l3ysdflgii8yhfm3jh4f-valgrind-3.14.0/bin/callgrind_control: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl -w"
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h78s69kf9sm39n13ivm5mmcwfxny2gxz-valgrind-3.14.0-dev/lib
patching script interpreter paths in /nix/store/h78s69kf9sm39n13ivm5mmcwfxny2gxz-valgrind-3.14.0-dev
gzipping man pages under /nix/store/x1h0q0n5dqwxkrrfxaapi4j42zwbmv7y-valgrind-3.14.0-man/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x1h0q0n5dqwxkrrfxaapi4j42zwbmv7y-valgrind-3.14.0-man
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7dw3fivmbfrrnswnxwjx2q3pq8pinlkz-valgrind-3.14.0-doc
/nix/store/yc70dwxsr080l3ysdflgii8yhfm3jh4f-valgrind-3.14.0
```
