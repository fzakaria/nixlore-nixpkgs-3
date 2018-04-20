From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 156 -> 157
Date: Fri, 20 Apr 2018 10:22:25 +0000
Message-ID: <39218.c383053931@nixpkgs.nixlore.dev>
In-Reply-To: <39218@nixpkgs.nixlore.dev>
References: <39218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39218#issuecomment-383053931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39218&attempt_id=e978e849-0529-42c8-b0e4-01aff6d6f59d)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157...
moving /nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/sbin/* to /nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157/bin
/nix/store/vllz51j5w0kh9mypwna7z6nnxms5basb-mcelog-157
```
