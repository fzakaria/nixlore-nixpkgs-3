From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpa: 0.9.10 -> 0.10.0
Date: Wed, 17 Oct 2018 12:28:59 +0000
Message-ID: <48620.c430608524@nixpkgs.nixlore.dev>
In-Reply-To: <48620@nixpkgs.nixlore.dev>
References: <48620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48620#issuecomment-430608524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48620&attempt_id=6f8b737e-88c9-44a9-b02d-09cda0004c97)

Attempted: gpa

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0
shrinking /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0/bin/gpa
gzipping man pages under /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0/bin
patching script interpreter paths in /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0
checking for references to /build in /nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0...
/nix/store/n6lcrhzdkw987f7qrmyv28dk9b6f00m8-gpa-0.10.0
```
