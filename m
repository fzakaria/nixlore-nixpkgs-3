From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.16.0 -> 9.1.17.0
Date: Thu, 26 Apr 2018 11:19:23 +0000
Message-ID: <39540.c384604065@nixpkgs.nixlore.dev>
In-Reply-To: <39540@nixpkgs.nixlore.dev>
References: <39540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39540#issuecomment-384604065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39540&attempt_id=45a569ce-2d65-41ee-b2fa-d19682d26965)

Attempted: jruby

Partial log (click to expand)
```
mkdir: created directory '/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/lib/jruby/gems'
mkdir: created directory '/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/lib/jruby/gems/2.3.0'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/lib  /nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/bin
patching script interpreter paths in /nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0
/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/pz5szks20356y7mw887jm13pbdbbap0z-jruby-9.1.17.0
```
