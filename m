From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.5 -> 3.3.6
Date: Tue, 19 Jun 2018 17:09:15 +0000
Message-ID: <42253.c398474486@nixpkgs.nixlore.dev>
In-Reply-To: <42253@nixpkgs.nixlore.dev>
References: <42253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42253#issuecomment-398474486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42253&attempt_id=924fe669-f72e-4ce2-9d17-2a87f8975387)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-plugin-url-mappings-3.3.6-sources.asc.sha1' -> '/nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/./dist/grails-plugin-url-mappings-3.3.6-sources.asc.sha1'
'./dist/grails-bootstrap-3.3.6-javadoc.asc' -> '/nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/./dist/grails-bootstrap-3.3.6-javadoc.asc'
'./dist/grails-plugin-rest-3.3.6.jar.sha1' -> '/nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/./dist/grails-plugin-rest-3.3.6.jar.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/lib  /nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/bin
patching script interpreter paths in /nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6
/nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sp0w4frknlgjhmw18j8rsj5sgaf95zhm-grails-3.3.6...
```
