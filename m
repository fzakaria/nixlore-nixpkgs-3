From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.48 -> 1.4.49
Date: Sat, 17 Mar 2018 05:20:31 +0000
Message-ID: <37215.c373895538@nixpkgs.nixlore.dev>
In-Reply-To: <37215@nixpkgs.nixlore.dev>
References: <37215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37215#issuecomment-373895538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37215&attempt_id=5d912e1e-5ddd-4e01-9b16-d3f67cd39e12)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/lib/mod_cgi.so
shrinking /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/lib/mod_expire.so
shrinking /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/lib/mod_deflate.so
shrinking /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/lib/mod_scgi.so
gzipping man pages under /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/lib  /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/sbin
patching script interpreter paths in /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49
checking for references to /build in /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49...
moving /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/sbin/* to /nix/store/zqq4z003jl443djfygasflfqk091wphx-lighttpd-1.4.49/bin
```
