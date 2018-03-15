From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.3 -> 17.11.4
Date: Thu, 15 Mar 2018 16:03:16 +0000
Message-ID: <37117.c373429401@nixpkgs.nixlore.dev>
In-Reply-To: <37117@nixpkgs.nixlore.dev>
References: <37117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37117#issuecomment-373429401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37117&attempt_id=94c69e2b-6c9c-4cc7-8177-4d9e9bd4ebcd)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/lib  /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/bin  /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/sbin
patching script interpreter paths in /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4
checking for references to /build in /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4...
moving /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/sbin/* to /nix/store/h9czl5bz6d2qwdc30fwgs6yyv47fclmj-slurm-17.11.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wz08vm8cg5ydf0r1g8faqylhv8mbab77-slurm-17.11.4-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wz08vm8cg5ydf0r1g8faqylhv8mbab77-slurm-17.11.4-dev
checking for references to /build in /nix/store/wz08vm8cg5ydf0r1g8faqylhv8mbab77-slurm-17.11.4-dev...
```
