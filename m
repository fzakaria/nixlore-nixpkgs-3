From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: switch to qt5
Date: Thu, 19 Apr 2018 21:16:32 +0000
Message-ID: <39174.c382883395@nixpkgs.nixlore.dev>
In-Reply-To: <39174@nixpkgs.nixlore.dev>
References: <39174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39174#issuecomment-382883395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39174&attempt_id=fc7401bb-0bc6-4aaa-b00e-7b8339e395df)

Attempted: gede

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1
shrinking /nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1/bin/.gede-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1/bin
patching script interpreter paths in /nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1
checking for references to /build in /nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1...
postPatchMkspecs
/nix/store/v9mlx90x9qaqh584yrvynr35bn954dc1-gede-2.6.1
```
