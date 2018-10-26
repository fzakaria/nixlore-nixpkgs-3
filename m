From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubicorn: init at 4c7f3623
Date: Fri, 26 Oct 2018 21:23:20 +0000
Message-ID: <49194.c433547402@nixpkgs.nixlore.dev>
In-Reply-To: <49194@nixpkgs.nixlore.dev>
References: <49194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49194#issuecomment-433547402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49194&attempt_id=5ef5bbc7-cdb1-4cdb-99f1-bf39e48f9b63)

Attempted: kubicorn

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin
shrinking /nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin/bin/kubicorn
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin/bin
patching script interpreter paths in /nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin
checking for references to /build in /nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/8i1vvg9j670jgg8fc75a0hhysq3i95kp-kubicorn-2018-10-13-4c7f362-bin
```
