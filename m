From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Tue, 15 May 2018 12:06:05 +0000
Message-ID: <40522.c389142912@nixpkgs.nixlore.dev>
In-Reply-To: <40522@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#issuecomment-389142912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40522&attempt_id=03ad72bd-e168-400a-8f0b-bebc6724ae8a)

Attempted: nexus

Partial log (click to expand)
```
'.install4j/user/guava-21.0.jar' -> '/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/.install4j/user/guava-21.0.jar'
'.install4j/user/install4j-common-1.1.1.jar' -> '/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/.install4j/user/install4j-common-1.1.1.jar'
'.install4j/user/install4j-slf4j-1.1.1.jar' -> '/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/.install4j/user/install4j-slf4j-1.1.1.jar'
'.install4j/user/slf4j-api-1.7.25.jar' -> '/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/.install4j/user/slf4j-api-1.7.25.jar'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/lib  /nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/bin
patching script interpreter paths in /nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01
/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/bin/nexus.orig: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/931ixwcd7zlmk7y3r6lxi5jsilfiav73-nexus-3.11.0-01/bin/.nexus-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
