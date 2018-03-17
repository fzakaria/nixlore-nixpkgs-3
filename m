From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.48 -> 1.4.49
Date: Sat, 17 Mar 2018 05:21:36 +0000
Message-ID: <37215.c373895576@nixpkgs.nixlore.dev>
In-Reply-To: <37215@nixpkgs.nixlore.dev>
References: <37215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37215#issuecomment-373895576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37215&attempt_id=b5d7ec81-44ba-482b-960f-5ad556043873)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/lib/mod_webdav.so
shrinking /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/lib/mod_evasive.so
shrinking /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/lib/mod_flv_streaming.so
gzipping man pages under /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/lib  /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/sbin
patching script interpreter paths in /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49
checking for references to /build in /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49...
moving /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/sbin/* to /nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49/bin
/nix/store/j35x0anc6icbcn138ypqrsxkybkahfh0-lighttpd-1.4.49
```
