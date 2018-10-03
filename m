From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.4.1 -> 1.4.2
Date: Wed, 03 Oct 2018 08:34:40 +0000
Message-ID: <47716.c426555131@nixpkgs.nixlore.dev>
In-Reply-To: <47716@nixpkgs.nixlore.dev>
References: <47716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47716#issuecomment-426555131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47716&attempt_id=216b0ad1-c41b-447c-b101-dcb4f5b88b3b)

Attempted: visualvm

Partial log (click to expand)
```
shrinking /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/profiler/lib/deployed/jdk16/hpux-pa_risc2.0w/libprofilerinterface.sl
shrinking /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/profiler/lib/deployed/jdk16/solaris-sparcv9/libprofilerinterface.so
shrinking /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/profiler/lib/deployed/jdk16/linux/libprofilerinterface.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/bin
patching script interpreter paths in /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2
/nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2...
/nix/store/1ny6nwsw93dgkirawar7ayg88162485i-visualvm-1.4.2
```
