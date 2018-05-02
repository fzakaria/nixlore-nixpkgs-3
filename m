From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Wed, 02 May 2018 16:11:10 +0000
Message-ID: <39688.c386033004@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-386033004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=c82e3570-1f4b-46a2-8c9c-b3b20027043d)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/lib  /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/bin  /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/sbin
patching script interpreter paths in /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5
checking for references to /build in /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5...
moving /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/sbin/* to /nix/store/lc6azissw9dhac1q4vscrsszbxr58rhz-slurm-17.11.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/bid2sq0nci5s1qhhjq4gvschhsmd9nsv-slurm-17.11.5-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bid2sq0nci5s1qhhjq4gvschhsmd9nsv-slurm-17.11.5-dev
checking for references to /build in /nix/store/bid2sq0nci5s1qhhjq4gvschhsmd9nsv-slurm-17.11.5-dev...
```
