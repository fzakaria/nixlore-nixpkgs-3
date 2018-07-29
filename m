From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.0.0 -> 11.1.0
Date: Sun, 29 Jul 2018 18:58:20 +0000
Message-ID: <44085.c408698045@nixpkgs.nixlore.dev>
In-Reply-To: <44085@nixpkgs.nixlore.dev>
References: <44085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44085#issuecomment-408698045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44085&attempt_id=45e5d800-448f-457b-bc63-c1f6b9d9f94f)

Attempted: gitlab-runner

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin
shrinking /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin/bin/gitlab-runner
shrinking /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin/bin/scripts
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin/bin
patching script interpreter paths in /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin
checking for references to /build in /nix/store/zapsdrra2x3dn2i339xhyr33jj1fs3p4-gitlab-runner-11.1.0-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
```
