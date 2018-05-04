From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Fri, 04 May 2018 13:46:38 +0000
Message-ID: <39923.c386606375@nixpkgs.nixlore.dev>
In-Reply-To: <39923@nixpkgs.nixlore.dev>
References: <39923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39923#issuecomment-386606375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39923&attempt_id=7fbe7206-7025-482b-bee9-677a2efb0211)

Attempted: glogg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4
shrinking /nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4/bin/glogg
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4/bin
patching script interpreter paths in /nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4
checking for references to /build in /nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4...
postPatchMkspecs
/nix/store/6nh4gfzq5fxww3g0p92hs4hr314kvm34-glogg-1.1.4
```
