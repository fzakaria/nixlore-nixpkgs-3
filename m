From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:20:52 +0000
Message-ID: <50747.c440356657@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#issuecomment-440356657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50747&attempt_id=80e58f96-15f3-43d0-b263-2999bbd4d7c6)

Attempted: traverso

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5
shrinking /nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5/bin/traverso
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5/bin
patching script interpreter paths in /nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5
checking for references to /build in /nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5...
postPatchMkspecs
/nix/store/91cv2yj4cc120cmz24wylcwcbnjssqgr-traverso-0.49.5
```
