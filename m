From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: 7.1 -> 7.2
Date: Sat, 10 Nov 2018 02:17:13 +0000
Message-ID: <50103.c437550530@nixpkgs.nixlore.dev>
In-Reply-To: <50103@nixpkgs.nixlore.dev>
References: <50103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50103#issuecomment-437550530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50103&attempt_id=4da83f32-43b7-41aa-83b5-1c123d0811b8)

Attempted: gradio

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2
shrinking /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2/bin/gradio
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2/bin
patching script interpreter paths in /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2
checking for references to /build in /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2...
Wrapping program /nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2/bin/gradio
/nix/store/bdnsyarmzdsds3bhcsl755frrzm9zwad-gradio-7.2
```
