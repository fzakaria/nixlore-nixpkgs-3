From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eccodes: 2.8.2 -> 2.9.0
Date: Wed, 03 Oct 2018 22:08:34 +0000
Message-ID: <47822.c426820379@nixpkgs.nixlore.dev>
In-Reply-To: <47822@nixpkgs.nixlore.dev>
References: <47822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47822#issuecomment-426820379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47822&attempt_id=2a5fdd0a-1fa4-49d6-9f43-d9cab062a391)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/tigge_accumulations
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/codes_info
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/lib/libeccodes_f90.so
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/lib/libeccodes.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/lib  /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin
patching script interpreter paths in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0
/nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0...
/nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0
```
