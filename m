From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.2 -> 3.3.3
Date: Sat, 31 Mar 2018 15:00:30 +0000
Message-ID: <38230.c377699027@nixpkgs.nixlore.dev>
In-Reply-To: <38230@nixpkgs.nixlore.dev>
References: <38230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38230#issuecomment-377699027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38230&attempt_id=bda66353-f85f-4cf7-8a7d-05262d2293b0)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-web-mvc-3.3.3.asc.sha1' -> '/nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/./dist/grails-web-mvc-3.3.3.asc.sha1'
'./dist/grails-gradle-plugin-3.3.3-sources.jar' -> '/nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/./dist/grails-gradle-plugin-3.3.3-sources.jar'
'./dist/grails-plugin-databinding-3.3.3-sources.asc.sha1' -> '/nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/./dist/grails-plugin-databinding-3.3.3-sources.asc.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/lib  /nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/bin
patching script interpreter paths in /nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3
/nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/frwxcwdrb1krnp6pz6cijgnr95wf4qcy-grails-3.3.3...
```
