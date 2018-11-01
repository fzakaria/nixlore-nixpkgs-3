From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minishift: 1.25.0 -> 1.26.1
Date: Thu, 01 Nov 2018 23:36:40 +0000
Message-ID: <49610.c435222326@nixpkgs.nixlore.dev>
In-Reply-To: <49610@nixpkgs.nixlore.dev>
References: <49610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49610#issuecomment-435222326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49610&attempt_id=b86f6c81-5318-40f0-b75a-eed7229f79a3)

Attempted: minishift

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxpz7f6kv4jpjhg3n8r93472z2n012py-minishift-1.26.1-bin
shrinking /nix/store/nxpz7f6kv4jpjhg3n8r93472z2n012py-minishift-1.26.1-bin/bin/.minishift-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxpz7f6kv4jpjhg3n8r93472z2n012py-minishift-1.26.1-bin/bin
patching script interpreter paths in /nix/store/nxpz7f6kv4jpjhg3n8r93472z2n012py-minishift-1.26.1-bin
checking for references to /build in /nix/store/nxpz7f6kv4jpjhg3n8r93472z2n012py-minishift-1.26.1-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
