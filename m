From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move FDK codec to optional choice
Date: Thu, 12 Apr 2018 09:49:14 +0000
Message-ID: <38809.c380744602@nixpkgs.nixlore.dev>
In-Reply-To: <38809@nixpkgs.nixlore.dev>
References: <38809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38809#issuecomment-380744602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38809&attempt_id=cdd84285-1102-4d00-8c19-6e2e6b735ade)

Attempted: handbrake

Partial log (click to expand)
```
Wrapping program /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7/bin/ghb
Wrapping program /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7/bin/HandBrakeCLI
shrinking RPATHs of ELF executables and libraries in /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7
shrinking /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7/bin/.ghb-wrapped
shrinking /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7/bin/.HandBrakeCLI-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7/bin
patching script interpreter paths in /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7
checking for references to /tmp/nix-build-handbrake-1.0.7.drv-0 in /nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7...
/nix/store/bsbp2jg193p80v2hd6qdr13kikgrgvs3-handbrake-1.0.7
```
