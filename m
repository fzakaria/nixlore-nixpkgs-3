From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.1.3 -> 2.1.4
Date: Sun, 14 Oct 2018 10:11:01 +0000
Message-ID: <48380.c429612342@nixpkgs.nixlore.dev>
In-Reply-To: <48380@nixpkgs.nixlore.dev>
References: <48380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48380#issuecomment-429612342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48380&attempt_id=7500e44b-7411-4314-918a-45649b380a74)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.1.4'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4
shrinking /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4/lib/pgroonga.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4/lib  /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4/bin
patching script interpreter paths in /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4
checking for references to /build in /nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4...
/nix/store/rvwan8y52yfvvxdfnb8gp79r1pkwraa8-pgroonga-2.1.4
```
