From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.2 -> 5.1.3 (18.03)
Date: Sun, 15 Jul 2018 23:24:19 +0000
Message-ID: <43592.c405126102@nixpkgs.nixlore.dev>
In-Reply-To: <43592@nixpkgs.nixlore.dev>
References: <43592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43592#issuecomment-405126102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43592&attempt_id=1c1fc2de-fb94-4723-9096-37fc9ca3f202)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3
shrinking /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3/dbeaver/dbeaver
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3/bin
patching script interpreter paths in /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3
checking for references to /build in /nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3...
/nix/store/15nscsmdj72innxpdsa1kac79c61q140-dbeaver-ce-5.1.3
```
