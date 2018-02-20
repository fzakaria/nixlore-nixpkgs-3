From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.6.13 -> 2.7.6
Date: Tue, 20 Feb 2018 16:14:54 +0000
Message-ID: <35224.c367029557@nixpkgs.nixlore.dev>
In-Reply-To: <35224@nixpkgs.nixlore.dev>
References: <35224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35224#issuecomment-367029557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35224&attempt_id=e9fd7976-1464-44aa-919b-33e826f3c4fa)

Partial log (click to expand)
```
shrinking /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/gdbm.so
shrinking /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/digest.so
shrinking /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/lib/ruby/2.4.0/x86_64-linux/fcntl.so
shrinking /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/lib/libruby.so.2.4.3
gzipping man pages under /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/lib  /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3/bin 
patching script interpreter paths in /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3
checking for references to /tmp/nix-build-ruby-2.4.3.drv-0 in /nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3...
/nix/store/yabk3cw5y0mmslxinmhsm8gghyi63fil-ruby-2.4.3
```
