From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.bignums: enable for Coq version 8.9
Date: Mon, 12 Nov 2018 11:30:49 +0000
Message-ID: <50264.c437847218@nixpkgs.nixlore.dev>
In-Reply-To: <50264@nixpkgs.nixlore.dev>
References: <50264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50264#issuecomment-437847218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50264&attempt_id=5b5d353b-b8cc-4c72-ac43-68f474ac8da8)

Attempted: coqPackages_8_9.bignums

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums
shrinking /nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums/lib/coq/8.9/user-contrib/Bignums/bignums_syntax_plugin.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums/lib
patching script interpreter paths in /nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums
checking for references to /build in /nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums...
/nix/store/736pphas0l59fasj21wxlirkd0ak7s2y-coq8.9-bignums
```
