From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 4.7.5 -> 4.8.1
Date: Sun, 26 Aug 2018 06:30:27 +0000
Message-ID: <45640.c416017303@nixpkgs.nixlore.dev>
In-Reply-To: <45640@nixpkgs.nixlore.dev>
References: <45640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45640#issuecomment-416017303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45640&attempt_id=ba3e4972-2cf6-43c1-a868-986bd487ee19)

Attempted: subsurface

Partial log (click to expand)
```
-- Installing: /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1/bin/subsurface
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1
shrinking /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1/bin/.subsurface-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1/bin
patching script interpreter paths in /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1
checking for references to /build in /nix/store/3jv0q90fzwx3c6xyhb5vxqr4hl9jnyi5-subsurface-4.8.1...
postPatchMkspecs
```
