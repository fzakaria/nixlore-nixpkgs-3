From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: init at v0.100
Date: Mon, 14 May 2018 23:13:21 +0000
Message-ID: <40471.c388991891@nixpkgs.nixlore.dev>
In-Reply-To: <40471@nixpkgs.nixlore.dev>
References: <40471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40471#issuecomment-388991891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40471&attempt_id=6ce206a8-ba71-410a-b48f-06fe486c0d6b)

Attempted: qtchan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100
shrinking /nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100/bin/qtchan
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100/bin
patching script interpreter paths in /nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100
checking for references to /build in /nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100...
postPatchMkspecs
postPatchMkspecs
/nix/store/fx824g694aj145cjja974y1qhphbpn7r-qtchan-0.100
```
