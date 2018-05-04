From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 13:59:27 +0000
Message-ID: <39968.c386610174@nixpkgs.nixlore.dev>
In-Reply-To: <39968@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#issuecomment-386610174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39968&attempt_id=63364ad6-0b59-4d42-a305-58ec01fcccc4)

Attempted: xidlehook

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5
shrinking /nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5/bin/.xidlehook-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5/bin
patching script interpreter paths in /nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5
checking for references to /build in /nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5...
/nix/store/wsjklrqkyn3qidcb9gbcvs9y8mnw9y70-xidlehook-0.4.5
```
