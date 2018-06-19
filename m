From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.5 -> 3.3.6
Date: Tue, 19 Jun 2018 17:09:01 +0000
Message-ID: <42253.c398474404@nixpkgs.nixlore.dev>
In-Reply-To: <42253@nixpkgs.nixlore.dev>
References: <42253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42253#issuecomment-398474404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42253&attempt_id=20ca5ce9-fda5-4a5e-ba69-f04fa1d8aed7)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-plugin-url-mappings-3.3.6-sources.asc.sha1' -> '/nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/./dist/grails-plugin-url-mappings-3.3.6-sources.asc.sha1'
'./dist/grails-bootstrap-3.3.6-javadoc.asc' -> '/nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/./dist/grails-bootstrap-3.3.6-javadoc.asc'
'./dist/grails-plugin-rest-3.3.6.jar.sha1' -> '/nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/./dist/grails-plugin-rest-3.3.6.jar.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/lib  /nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/bin
patching script interpreter paths in /nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6
/nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yv8vh3l8h4sl2mm7p7brhjyg5p0s46qd-grails-3.3.6...
```
