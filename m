From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.6.13 -> 2.7.6
Date: Tue, 20 Feb 2018 16:28:26 +0000
Message-ID: <35224.c367034177@nixpkgs.nixlore.dev>
In-Reply-To: <35224@nixpkgs.nixlore.dev>
References: <35224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35224#issuecomment-367034177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35224&attempt_id=bcd62d10-f99f-435b-881d-ea17b782af72)

Partial log (click to expand)
```
shrinking /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/syslog.so
shrinking /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/zlib.so
shrinking /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/ripper.so
shrinking /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/lib/ruby/2.4.0/aarch64-linux/socket.so
gzipping man pages under /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/lib  /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3/bin
patching script interpreter paths in /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3
checking for references to /build in /nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3...
/nix/store/3i67v5n76g3ck3pi7gpcs551my3bhxay-ruby-2.4.3
```
