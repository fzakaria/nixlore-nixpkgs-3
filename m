From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: init at 2018-10-11
Date: Wed, 31 Oct 2018 09:33:26 +0000
Message-ID: <49467.c434619666@nixpkgs.nixlore.dev>
In-Reply-To: <49467@nixpkgs.nixlore.dev>
References: <49467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49467#issuecomment-434619666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49467&attempt_id=0df81567-28e3-4b48-afa4-9ddf50fc2a40)

Attempted: cmusfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11
shrinking /nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11/bin/cmusfm
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11/bin
patching script interpreter paths in /nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11
checking for references to /build in /nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11...
/nix/store/k8rvnj0r31cmiz64czj7hjsz5ri91rck-cmusfm-unstable-2018-10-11
```
