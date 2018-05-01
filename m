From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: don't save imgui.ini to working directory
Date: Tue, 01 May 2018 09:12:55 +0000
Message-ID: <39801.c385631089@nixpkgs.nixlore.dev>
In-Reply-To: <39801@nixpkgs.nixlore.dev>
References: <39801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39801#issuecomment-385631089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39801&attempt_id=d2e26af0-00a5-40c6-afab-991977e73e51)

Attempted: goxel

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0/bin/goxel
shrinking RPATHs of ELF executables and libraries in /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0
shrinking /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0/bin/.goxel-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0/bin
patching script interpreter paths in /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0
checking for references to /build in /nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0...
/nix/store/gm1jh2rgbh47y9xba4dignnl2k9phc0b-goxel-0.8.0
```
