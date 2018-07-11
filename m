From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtx: 1.9.0 -> 1.9.1
Date: Wed, 11 Jul 2018 05:19:50 +0000
Message-ID: <43321.c404048152@nixpkgs.nixlore.dev>
In-Reply-To: <43321@nixpkgs.nixlore.dev>
References: <43321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43321#issuecomment-404048152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43321&attempt_id=17f66f9d-f34c-4a63-8ce0-60d247539585)

Attempted: wsjtx

Partial log (click to expand)
```
shrinking /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1/bin/message_aggregator
shrinking /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1/bin/udp_daemon
shrinking /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1/bin/wsjtx
gzipping man pages under /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1/bin
patching script interpreter paths in /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1
checking for references to /build in /nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1...
postPatchMkspecs
/nix/store/4jxbqndfk5z870g1b5zbswbl7i7xwkss-wsjtx-1.9.1
```
