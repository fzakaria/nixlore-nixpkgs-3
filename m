From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.6.1 -> 2.8
Date: Sun, 18 Nov 2018 11:00:03 +0000
Message-ID: <50574.c439684038@nixpkgs.nixlore.dev>
In-Reply-To: <50574@nixpkgs.nixlore.dev>
References: <50574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50574#issuecomment-439684038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50574&attempt_id=eb38c530-5cf5-4f08-b74d-7ab970efccc3)

Attempted: rednotebook

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8/lib  /nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8/bin
patching script interpreter paths in /nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8
checking for references to /build in /nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8...
wrapping `/nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8/bin/rednotebook'...
/nix/store/67g1lnikr868zpazzrkq368g6y02nww1-rednotebook-2.8
```
