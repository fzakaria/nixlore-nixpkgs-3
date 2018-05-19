From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak gv (fixes #34841)
Date: Sat, 19 May 2018 16:57:28 +0000
Message-ID: <40658.c390418096@nixpkgs.nixlore.dev>
In-Reply-To: <40658@nixpkgs.nixlore.dev>
References: <40658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40658#issuecomment-390418096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40658&attempt_id=429e1a1b-4df5-4520-b9f0-96961e8e8f58)

Attempted: gv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4
shrinking /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4/bin/gv
gzipping man pages under /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4/bin
patching script interpreter paths in /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4
/nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4/bin/gv-update-userconfig: interpreter directive changed from " /usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4...
/nix/store/702bn4z4fzf88a8vcmchr6d321d79n75-gv-3.7.4
```
