From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.6 -> 3.3.8
Date: Fri, 17 Aug 2018 09:21:26 +0000
Message-ID: <45221.c413808965@nixpkgs.nixlore.dev>
In-Reply-To: <45221@nixpkgs.nixlore.dev>
References: <45221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45221#issuecomment-413808965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45221&attempt_id=badee80b-56be-423a-a6ef-8e036f418907)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-web-url-mappings-3.3.8-sources.jar.sha1' -> '/nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/./dist/grails-web-url-mappings-3.3.8-sources.jar.sha1'
'./dist/grails-web-url-mappings-3.3.8.jar' -> '/nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/./dist/grails-web-url-mappings-3.3.8.jar'
'./dist/grails-web-url-mappings-3.3.8.jar.sha1' -> '/nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/./dist/grails-web-url-mappings-3.3.8.jar.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/lib  /nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/bin
patching script interpreter paths in /nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8
/nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n1llf8xx4anbcyr84s8kxjiqjpnc4xfk-grails-3.3.8...
```
