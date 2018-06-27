From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.11.0 -> 3.12.1
Date: Wed, 27 Jun 2018 06:56:28 +0000
Message-ID: <42636.c400563551@nixpkgs.nixlore.dev>
In-Reply-To: <42636@nixpkgs.nixlore.dev>
References: <42636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42636#issuecomment-400563551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42636&attempt_id=56fb29d5-3ec8-4e4d-b729-54cc0f534110)

Attempted: nexus

Partial log (click to expand)
```
'.install4j/user/guava-25.0-jre.jar' -> '/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/.install4j/user/guava-25.0-jre.jar'
'.install4j/user/install4j-common-1.1.1.jar' -> '/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/.install4j/user/install4j-common-1.1.1.jar'
'.install4j/user/install4j-slf4j-1.1.1.jar' -> '/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/.install4j/user/install4j-slf4j-1.1.1.jar'
'.install4j/user/slf4j-api-1.7.25.jar' -> '/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/.install4j/user/slf4j-api-1.7.25.jar'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/lib  /nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/bin
patching script interpreter paths in /nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01
/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/bin/.nexus-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/ynyn0k3dljc3sg66c1s72cvcj6ia2d54-nexus-3.12.1-01/bin/nexus.orig: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
```
