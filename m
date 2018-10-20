From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minishift: init at 1.25.0
Date: Sat, 20 Oct 2018 04:26:37 +0000
Message-ID: <48736.c431547565@nixpkgs.nixlore.dev>
In-Reply-To: <48736@nixpkgs.nixlore.dev>
References: <48736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48736#issuecomment-431547565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48736&attempt_id=e2498a30-b5d9-414a-a666-8144aa526808)

Attempted: minishift

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fllxcsakyx9fqfya3bylab5b4l23v3as-minishift-1.25.0-bin
shrinking /nix/store/fllxcsakyx9fqfya3bylab5b4l23v3as-minishift-1.25.0-bin/bin/.minishift-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fllxcsakyx9fqfya3bylab5b4l23v3as-minishift-1.25.0-bin/bin
patching script interpreter paths in /nix/store/fllxcsakyx9fqfya3bylab5b4l23v3as-minishift-1.25.0-bin
checking for references to /build in /nix/store/fllxcsakyx9fqfya3bylab5b4l23v3as-minishift-1.25.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
