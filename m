From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.14.21 -> 2.15.1
Date: Wed, 10 Oct 2018 21:42:53 +0000
Message-ID: <48035.c428743343@nixpkgs.nixlore.dev>
In-Reply-To: <48035@nixpkgs.nixlore.dev>
References: <48035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48035#issuecomment-428743343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48035&attempt_id=a969ec2e-8532-4445-963d-51c309345449)

Attempted: flexget

Partial log (click to expand)
```
Successfully installed FlexGet-2.15.1
/private/tmp/nix-build-FlexGet-2.15.1.drv-0/FlexGet-2.15.1
glibPreFixupPhase
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w0q13kr24cr0yjlvk6qgr6qjdaxvgk2-FlexGet-2.15.1/lib  /nix/store/2w0q13kr24cr0yjlvk6qgr6qjdaxvgk2-FlexGet-2.15.1/bin
patching script interpreter paths in /nix/store/2w0q13kr24cr0yjlvk6qgr6qjdaxvgk2-FlexGet-2.15.1
wrapping `/nix/store/2w0q13kr24cr0yjlvk6qgr6qjdaxvgk2-FlexGet-2.15.1/bin/flexget'...
wrapping `/nix/store/2w0q13kr24cr0yjlvk6qgr6qjdaxvgk2-FlexGet-2.15.1/bin/flexget-headless'...
pytestcachePhase
```
