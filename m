From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eccodes: 2.8.2 -> 2.9.0
Date: Fri, 12 Oct 2018 15:36:55 +0000
Message-ID: <47822.c429367872@nixpkgs.nixlore.dev>
In-Reply-To: <47822@nixpkgs.nixlore.dev>
References: <47822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47822#issuecomment-429367872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47822&attempt_id=bbbc8f74-4971-4cd9-9499-c884186f9708)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/metar_compare
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/gts_get
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/codes_parser
shrinking /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/bufr_index_build
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/lib  /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin
patching script interpreter paths in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0
/nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0...
/nix/store/c3xjgwnfzrf24vdqm553l4q4g39mfc6s-eccodes-2.9.0
```
