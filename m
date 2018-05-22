From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Tue, 22 May 2018 10:53:30 +0000
Message-ID: <40873.c390948375@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390948375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=a931865a-4407-402d-a178-4c3e6e5cbd5d)

Attempted: vala_0_36, vala_0_40

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6/lib  /nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6/bin
patching script interpreter paths in /nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6
/nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6/bin/vala-gen-introspect-0.40: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/f473432schwlsbacy9pk0nq1fkmf64pw-vala-0.40.6-devdoc
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f473432schwlsbacy9pk0nq1fkmf64pw-vala-0.40.6-devdoc
checking for references to /build in /nix/store/f473432schwlsbacy9pk0nq1fkmf64pw-vala-0.40.6-devdoc...
/nix/store/8xi9s06saab3ph7l3rv7214irl9p1zsf-vala-0.36.13
/nix/store/6p96sp1x5mb57wfp6fbxk3n09ramgkfm-vala-0.40.6
```
