From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.2 -> 2.5.3
Date: Sat, 20 Oct 2018 08:09:38 +0000
Message-ID: <48693.c431559446@nixpkgs.nixlore.dev>
In-Reply-To: <48693@nixpkgs.nixlore.dev>
References: <48693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48693#issuecomment-431559446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48693&attempt_id=eb41f684-c376-4189-ab24-4f9a798df76b)

Attempted: ruby

Partial log (click to expand)
```
shrinking /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/2.5.0/x86_64-linux/enc/gb2312.so
shrinking /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/2.5.0/x86_64-linux/enc/iso_8859_5.so
shrinking /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/libruby.so.2.5.3
shrinking /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin/ruby
gzipping man pages under /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib  /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin
patching script interpreter paths in /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3
checking for references to /build in /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3...
/nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3
```
