From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.17.0 -> 9.2.0.0
Date: Sat, 26 May 2018 21:27:52 +0000
Message-ID: <41115.c392289165@nixpkgs.nixlore.dev>
In-Reply-To: <41115@nixpkgs.nixlore.dev>
References: <41115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41115#issuecomment-392289165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41115&attempt_id=db506366-1cd6-433c-9a6e-db34de0f9226)

Attempted: jruby

Partial log (click to expand)
```
mkdir: created directory '/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/lib/jruby/gems'
mkdir: created directory '/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/lib/jruby/gems/2.3.0'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/lib  /nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/bin
patching script interpreter paths in /nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0
/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/q87151j3r7zrkfh41srbvg1ijx93g1bk-jruby-9.2.0.0
```
