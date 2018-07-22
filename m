From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.14 -> 1.6.15
Date: Sun, 22 Jul 2018 02:11:43 +0000
Message-ID: <43943.c406835972@nixpkgs.nixlore.dev>
In-Reply-To: <43943@nixpkgs.nixlore.dev>
References: <43943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43943#issuecomment-406835972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43943&attempt_id=738fd14c-362f-4ac0-ab26-4928c770818c)

Attempted: focuswriter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15
shrinking /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15/bin/focuswriter
gzipping man pages under /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15/bin
patching script interpreter paths in /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15
checking for references to /build in /nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15...
postPatchMkspecs
postPatchMkspecs
/nix/store/gkhf32y2hky7qvk5rc1rsy71i222nwhg-focuswriter-1.6.15
```
