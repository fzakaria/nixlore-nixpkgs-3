From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.3 -> 3.3.5
Date: Fri, 20 Apr 2018 12:22:45 +0000
Message-ID: <39234.c383078829@nixpkgs.nixlore.dev>
In-Reply-To: <39234@nixpkgs.nixlore.dev>
References: <39234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39234#issuecomment-383078829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39234&attempt_id=8330ef45-ddf1-4de4-bc88-e9360412c058)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-spring-3.3.5-sources.jar' -> '/nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/./dist/grails-spring-3.3.5-sources.jar'
'./dist/grails-plugin-controllers-3.3.5-sources.jar' -> '/nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/./dist/grails-plugin-controllers-3.3.5-sources.jar'
post-installation fixup
moving /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/doc to /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/lib  /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/bin
patching script interpreter paths in /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5
/nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cy2fxxg1yjiksfkg4y3wn7r3dsdlijcz-grails-3.3.5...
```
