From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.12.8 -> 2.12.10
Date: Sat, 07 Jul 2018 23:18:24 +0000
Message-ID: <43154.c403249093@nixpkgs.nixlore.dev>
In-Reply-To: <43154@nixpkgs.nixlore.dev>
References: <43154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43154#issuecomment-403249093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43154&attempt_id=a2bef921-89a6-44cb-ada5-4b6ee2dccfda)

Attempted: texstudio

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10
shrinking /nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10/bin/texstudio
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10/bin 
patching script interpreter paths in /nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10
checking for references to /tmp/nix-build-texstudio-2.12.10.drv-0 in /nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/841pfsivk76s67vnw0mvjwyp3mlbwzwg-texstudio-2.12.10
```
