From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.10 -> 1.1.11
Date: Wed, 03 Oct 2018 12:39:25 +0000
Message-ID: <47746.c426622256@nixpkgs.nixlore.dev>
In-Reply-To: <47746@nixpkgs.nixlore.dev>
References: <47746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47746#issuecomment-426622256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47746&attempt_id=5f5c70c0-f008-4bd7-9c26-5da676ce6965)

Attempted: packagekit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11/lib  /nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11/libexec  /nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11/bin
patching script interpreter paths in /nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11
/nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/33xwh24dlp6pjfdbg5lqj3032bl378xq-packagekit-1.1.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/4xnmrcid2rpv50isw82lg8wbddqmic2d-packagekit-1.1.11-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xnmrcid2rpv50isw82lg8wbddqmic2d-packagekit-1.1.11-dev/lib
patching script interpreter paths in /nix/store/4xnmrcid2rpv50isw82lg8wbddqmic2d-packagekit-1.1.11-dev
checking for references to /build in /nix/store/4xnmrcid2rpv50isw82lg8wbddqmic2d-packagekit-1.1.11-dev...
```
