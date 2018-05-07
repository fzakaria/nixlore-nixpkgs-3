From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.2.0 -> 6.3.0
Date: Mon, 07 May 2018 06:02:28 +0000
Message-ID: <40071.c386965615@nixpkgs.nixlore.dev>
In-Reply-To: <40071@nixpkgs.nixlore.dev>
References: <40071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40071#issuecomment-386965615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40071&attempt_id=023de6ef-7d48-47e5-a73e-9362efb7f9dd)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3izfndcgafh6fwdws8yd1kra4hhdw3s8-pmd-6.3.0/lib  /nix/store/3izfndcgafh6fwdws8yd1kra4hhdw3s8-pmd-6.3.0/bin
patching script interpreter paths in /nix/store/3izfndcgafh6fwdws8yd1kra4hhdw3s8-pmd-6.3.0
/nix/store/3izfndcgafh6fwdws8yd1kra4hhdw3s8-pmd-6.3.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/3izfndcgafh6fwdws8yd1kra4hhdw3s8-pmd-6.3.0
```
