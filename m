From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.0 -> 3.3.2
Date: Thu, 08 Mar 2018 22:21:25 +0000
Message-ID: <36575.c371644698@nixpkgs.nixlore.dev>
In-Reply-To: <36575@nixpkgs.nixlore.dev>
References: <36575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36575#issuecomment-371644698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36575&attempt_id=f668865b-3fd1-45fe-9a54-56dda8e73bc8)

Partial log (click to expand)
```
'./dist/grails-bootstrap-3.3.2.asc.sha1' -> '/nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/./dist/grails-bootstrap-3.3.2.asc.sha1'
'./dist/grails-shell-3.3.2-javadoc.jar' -> '/nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/./dist/grails-shell-3.3.2-javadoc.jar'
'./dist/grails-plugin-interceptors-3.3.2-sources.asc.sha1' -> '/nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/./dist/grails-plugin-interceptors-3.3.2-sources.asc.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/lib  /nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/bin 
patching script interpreter paths in /nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2
/nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-grails-3.3.2.drv-0 in /nix/store/j3w2l8kqw37ndh3x7chkzw0mgryly4py-grails-3.3.2...
```
