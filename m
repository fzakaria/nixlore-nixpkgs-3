From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 20:06:42 +0000
Message-ID: <49550.c434829374@nixpkgs.nixlore.dev>
In-Reply-To: <49550@nixpkgs.nixlore.dev>
References: <49550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49550#issuecomment-434829374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49550&attempt_id=7a4b56bc-a28d-47f9-bda2-2e57b0bb51a2)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dihspgmifyl2aswazlzddlm9ksdmr2bj-openjpeg-2.3.0/lib  /nix/store/dihspgmifyl2aswazlzddlm9ksdmr2bj-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/dihspgmifyl2aswazlzddlm9ksdmr2bj-openjpeg-2.3.0
checking for references to /build in /nix/store/dihspgmifyl2aswazlzddlm9ksdmr2bj-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/5m30pm3fq6gwix0mzpf0qric65xdk2gv-openjpeg-2.3.0-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m30pm3fq6gwix0mzpf0qric65xdk2gv-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/5m30pm3fq6gwix0mzpf0qric65xdk2gv-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/5m30pm3fq6gwix0mzpf0qric65xdk2gv-openjpeg-2.3.0-dev...
/nix/store/dihspgmifyl2aswazlzddlm9ksdmr2bj-openjpeg-2.3.0
```
