From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: fix build on darwin
Date: Sat, 03 Nov 2018 00:14:53 +0000
Message-ID: <49661.c435543995@nixpkgs.nixlore.dev>
In-Reply-To: <49661@nixpkgs.nixlore.dev>
References: <49661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49661#issuecomment-435543995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49661&attempt_id=d15ee189-62e2-46f6-8572-96b766b321fd)

Attempted: bat

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0
shrinking /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0/bin/bat
gzipping man pages under /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0/bin
patching script interpreter paths in /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0
checking for references to /build in /nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0...
/nix/store/cmiwbs6rahh5x4y4igjjg7wfn09fw1r2-bat-0.8.0
```
