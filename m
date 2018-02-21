From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-up: 1.2.1 -> 1.3.2
Date: Wed, 21 Feb 2018 11:00:04 +0000
Message-ID: <35261.c367290574@nixpkgs.nixlore.dev>
In-Reply-To: <35261@nixpkgs.nixlore.dev>
References: <35261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35261#issuecomment-367290574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35261&attempt_id=7f455330-e8ce-4d0e-a5c1-8af091b90d8c)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2/bin/com.github.philip-scott.spice-up
shrinking RPATHs of ELF executables and libraries in /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2
shrinking /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2/bin/.com.github.philip-scott.spice-up-wrapped
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2/bin
patching script interpreter paths in /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2
checking for references to /build in /nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2...
/nix/store/wxvjdini4jvzyhax4r53czfh8423w99a-spice-up-1.3.2
```
