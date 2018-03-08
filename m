From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.0 -> 3.3.2
Date: Thu, 08 Mar 2018 22:21:28 +0000
Message-ID: <36575.c371644711@nixpkgs.nixlore.dev>
In-Reply-To: <36575@nixpkgs.nixlore.dev>
References: <36575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36575#issuecomment-371644711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36575&attempt_id=041df218-7d4f-4a1d-81c1-52945259f993)

Partial log (click to expand)
```
'./dist/grails-bootstrap-3.3.2.asc.sha1' -> '/nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/./dist/grails-bootstrap-3.3.2.asc.sha1'
'./dist/grails-shell-3.3.2-javadoc.jar' -> '/nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/./dist/grails-shell-3.3.2-javadoc.jar'
'./dist/grails-plugin-interceptors-3.3.2-sources.asc.sha1' -> '/nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/./dist/grails-plugin-interceptors-3.3.2-sources.asc.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/lib  /nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/bin
patching script interpreter paths in /nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2
/nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/cb8ibbyvhl0rsv8rpyr05v1rv88mgr0z-grails-3.3.2...
```
