From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubygems: 2.7.6 -> 2.7.7 and update src URL to official HTTPS location
Date: Sun, 19 Aug 2018 15:31:02 +0000
Message-ID: <45275.c414135415@nixpkgs.nixlore.dev>
In-Reply-To: <45275@nixpkgs.nixlore.dev>
References: <45275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45275#issuecomment-414135415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45275&attempt_id=25d0890d-1a1e-460b-aac8-58aa84f10400)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
shrinking /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4/lib/ruby/2.4.0/aarch64-linux/ripper.so
shrinking /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4/lib/ruby/2.4.0/aarch64-linux/socket.so
gzipping man pages under /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4/lib  /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4/bin
patching script interpreter paths in /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4
checking for references to /build in /nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4...
/nix/store/swx1jsqs8ybpkckp27ih5sn9mlyz8xqg-ruby-2.3.7
/nix/store/4j0mh1wm9d8jqy522hlmihak1ifz3dn2-ruby-2.4.4
/nix/store/cqv6y23hgh5hmbyl7ghsrn82zvk44j47-ruby-2.5.1
```
