From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.6.1 -> 1.9.1
Date: Thu, 18 Oct 2018 09:38:51 +0000
Message-ID: <48645.c430943593@nixpkgs.nixlore.dev>
In-Reply-To: <48645@nixpkgs.nixlore.dev>
References: <48645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48645#issuecomment-430943593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48645&attempt_id=20b5b6ff-6bba-407a-a342-4908f5f3b550)

Attempted: hcloud

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin
shrinking /nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin/bin/hcloud
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin/bin
patching script interpreter paths in /nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin
checking for references to /build in /nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/nk1dpzgv7kirg90pcxakfjdi6snjgcqx-hcloud-1.9.1-bin
```
