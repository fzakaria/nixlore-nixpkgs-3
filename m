From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.0.0 -> 9.2.1.0
Date: Fri, 09 Nov 2018 22:15:53 +0000
Message-ID: <50076.c437511920@nixpkgs.nixlore.dev>
In-Reply-To: <50076@nixpkgs.nixlore.dev>
References: <50076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50076#issuecomment-437511920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50076&attempt_id=399237d7-bc6a-439d-ac57-4c39bbb1a7b0)

Attempted: jruby

Partial log (click to expand)
```
shrinking /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/lib/jni/x86_64-Linux/libjffi-1.2.so
shrinking /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/lib/jni/i386-Linux/libjffi-1.2.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/lib  /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/bin
patching script interpreter paths in /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0
/nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0...
/nix/store/4vibxhydsabkjn0nkhl9cd9sq2yr25iv-jruby-9.2.1.0
```
