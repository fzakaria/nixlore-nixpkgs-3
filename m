From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: 20170720 -> 20180616
Date: Fri, 23 Nov 2018 11:04:03 +0000
Message-ID: <50944.c441212591@nixpkgs.nixlore.dev>
In-Reply-To: <50944@nixpkgs.nixlore.dev>
References: <50944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50944#issuecomment-441212591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50944&attempt_id=379b44f8-44bb-497f-8cf1-56662d89f5b2)

Attempted: urweb

Partial log (click to expand)
```
shrinking /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib/liburweb_http.so.0.0.0
shrinking /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib/liburweb_static.so.0.0.0
shrinking /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib/liburweb.so.0.0.0
shrinking /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib/liburweb_cgi.so.0.0.0
shrinking /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib/liburweb_fastcgi.so.0.0.0
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/lib  /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616/bin
patching script interpreter paths in /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616
checking for references to /build in /nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616...
/nix/store/kbvnzdk8yddxrqaam34db6rld4kn3p1r-urweb-20180616
```
