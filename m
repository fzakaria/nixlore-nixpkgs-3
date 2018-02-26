From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.2.60.0 -> 3.2.70.0
Date: Mon, 26 Feb 2018 08:27:58 +0000
Message-ID: <35630.c368424312@nixpkgs.nixlore.dev>
In-Reply-To: <35630@nixpkgs.nixlore.dev>
References: <35630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35630#issuecomment-368424312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35630&attempt_id=c8b4c4a6-642f-4dc9-9ab3-359235ea8990)

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhybsr8knlwdd4cfj6gqhj8vx4617aj4-emby-3.2.70.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhybsr8knlwdd4cfj6gqhj8vx4617aj4-emby-3.2.70.0/bin 
patching script interpreter paths in /nix/store/hhybsr8knlwdd4cfj6gqhj8vx4617aj4-emby-3.2.70.0
checking for references to /tmp/nix-build-emby-3.2.70.0.drv-0 in /nix/store/hhybsr8knlwdd4cfj6gqhj8vx4617aj4-emby-3.2.70.0...
/nix/store/hhybsr8knlwdd4cfj6gqhj8vx4617aj4-emby-3.2.70.0
```
