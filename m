From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove unsupported versions
Date: Tue, 13 Feb 2018 17:42:31 +0000
Message-ID: <34927.c365345240@nixpkgs.nixlore.dev>
In-Reply-To: <34927@nixpkgs.nixlore.dev>
References: <34927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34927#issuecomment-365345240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34927&attempt_id=4963fe10-37c7-4221-9b2f-b80abf8d47bd)

Partial log (click to expand)
```
shrinking /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/ripper.so
shrinking /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/socket.so
shrinking /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/lib/libruby.so.2.4.3
shrinking /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/bin/ruby
gzipping man pages under /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/lib  /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3/bin
patching script interpreter paths in /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3
checking for references to /build in /nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3...
/nix/store/rq02m2wm0bzpaj92ign8qrsxgh520mzd-ruby-2.4.3
```
