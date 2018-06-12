From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: add xsetroot and alsaUtils as runtime deps
Date: Tue, 12 Jun 2018 09:56:12 +0000
Message-ID: <41815.c396534439@nixpkgs.nixlore.dev>
In-Reply-To: <41815@nixpkgs.nixlore.dev>
References: <41815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41815#issuecomment-396534439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41815&attempt_id=1f9953ef-c041-4bba-979d-4b60004ca868)

Attempted: dwm-status

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0
shrinking /nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0/bin/.dwm-status-wrapped
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0/bin
patching script interpreter paths in /nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0
checking for references to /build in /nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0...
/nix/store/3zfmddkr3bnqrl1kmn8hfl71fsa0zpw4-dwm-status-0.4.0
```
