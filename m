From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.4.1 -> 1.4.2
Date: Wed, 03 Oct 2018 08:34:03 +0000
Message-ID: <47716.c426554936@nixpkgs.nixlore.dev>
In-Reply-To: <47716@nixpkgs.nixlore.dev>
References: <47716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47716#issuecomment-426554936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47716&attempt_id=9d5917fe-e29c-4a67-b5d0-8969773669fb)

Attempted: visualvm

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6smaycjsmdayyyaqyf9pc6csg4prxjr1-visualvm-1.4.2/bin
patching script interpreter paths in /nix/store/6smaycjsmdayyyaqyf9pc6csg4prxjr1-visualvm-1.4.2
/nix/store/6smaycjsmdayyyaqyf9pc6csg4prxjr1-visualvm-1.4.2/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/6smaycjsmdayyyaqyf9pc6csg4prxjr1-visualvm-1.4.2/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/6smaycjsmdayyyaqyf9pc6csg4prxjr1-visualvm-1.4.2
```
