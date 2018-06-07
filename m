From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.2 -> 0.4.3
Date: Thu, 07 Jun 2018 18:34:34 +0000
Message-ID: <41636.c395521525@nixpkgs.nixlore.dev>
In-Reply-To: <41636@nixpkgs.nixlore.dev>
References: <41636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41636#issuecomment-395521525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41636&attempt_id=3855b0b4-37f7-4428-8971-fd463f8ec3fd)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3
shrinking /nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3/bin/nheko
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3/bin
patching script interpreter paths in /nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3
checking for references to /build in /nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3...
postPatchMkspecs
/nix/store/8zrd7rklz092if1gb5ylabx6i5srvb4c-nheko-0.4.3
```
