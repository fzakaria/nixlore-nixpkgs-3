From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:09:26 +0000
Message-ID: <50302.c438299887@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438299887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=3848937f-1a06-43bf-9d23-7296b4ba4353)

Attempted: libredirect

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9xxxw6blssdmp1gcw2vsrwgpcxwg1z7-libredirect-0/lib
patching script interpreter paths in /nix/store/b9xxxw6blssdmp1gcw2vsrwgpcxwg1z7-libredirect-0
checking for references to /build in /nix/store/b9xxxw6blssdmp1gcw2vsrwgpcxwg1z7-libredirect-0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g1wwxvahmapkajbip73333442kfcans4-libredirect-0-hook
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g1wwxvahmapkajbip73333442kfcans4-libredirect-0-hook
checking for references to /build in /nix/store/g1wwxvahmapkajbip73333442kfcans4-libredirect-0-hook...
running install tests
/nix/store/b9xxxw6blssdmp1gcw2vsrwgpcxwg1z7-libredirect-0
```
