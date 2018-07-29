From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.5 -> 2.14.9
Date: Sun, 29 Jul 2018 08:23:22 +0000
Message-ID: <44189.c408660532@nixpkgs.nixlore.dev>
In-Reply-To: <44189@nixpkgs.nixlore.dev>
References: <44189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44189#issuecomment-408660532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44189&attempt_id=9e9b5f64-c9eb-4a83-a163-e8acf99a7dff)

Attempted: flexget

Partial log (click to expand)
```
Successfully installed FlexGet-2.14.9
/private/tmp/nix-build-FlexGet-2.14.9.drv-0/FlexGet-2.14.9
glibPreFixupPhase
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9/lib  /nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9/bin
patching script interpreter paths in /nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9
wrapping `/nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9/bin/flexget'...
wrapping `/nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9/bin/flexget-headless'...
/nix/store/bifyv8n74vv8fjnnknzdpmikxrmmgrw6-FlexGet-2.14.9
```
