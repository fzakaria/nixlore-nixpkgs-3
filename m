From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.3 -> 1.10.4
Date: Wed, 13 Jun 2018 13:05:02 +0000
Message-ID: <41888.c396929739@nixpkgs.nixlore.dev>
In-Reply-To: <41888@nixpkgs.nixlore.dev>
References: <41888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41888#issuecomment-396929739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41888&attempt_id=f87fe5c8-4f5c-427f-a517-999f15add508)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bz53miy1ahswpq6nfmzn6azgdvcgg2qv-kubernetes-1.10.4-man
checking for references to /build in /nix/store/bz53miy1ahswpq6nfmzn6azgdvcgg2qv-kubernetes-1.10.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/020m85xn6xh7rkg1a38kkr2bdrylvps0-kubernetes-1.10.4-pause
shrinking /nix/store/020m85xn6xh7rkg1a38kkr2bdrylvps0-kubernetes-1.10.4-pause/bin/pause
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/020m85xn6xh7rkg1a38kkr2bdrylvps0-kubernetes-1.10.4-pause/bin
patching script interpreter paths in /nix/store/020m85xn6xh7rkg1a38kkr2bdrylvps0-kubernetes-1.10.4-pause
checking for references to /build in /nix/store/020m85xn6xh7rkg1a38kkr2bdrylvps0-kubernetes-1.10.4-pause...
/nix/store/929vb0rf9fmmv2f4nx7dndqymnlg8rgx-kubernetes-1.10.4
```
