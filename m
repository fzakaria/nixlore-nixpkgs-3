From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.0.0 -> 1.1.0
Date: Mon, 07 May 2018 11:46:47 +0000
Message-ID: <40110.c387040010@nixpkgs.nixlore.dev>
In-Reply-To: <40110@nixpkgs.nixlore.dev>
References: <40110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40110#issuecomment-387040010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40110&attempt_id=faeae56d-e6b3-4af9-93aa-964b0cec04cd)

Attempted: fwup

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c img2fwup '/nix/store/9hbiyr9p5agp4qp07549dpsz5z0gg0bf-fwup-1.1.0/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.1.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.1.0.drv-0/source'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hbiyr9p5agp4qp07549dpsz5z0gg0bf-fwup-1.1.0/bin
patching script interpreter paths in /nix/store/9hbiyr9p5agp4qp07549dpsz5z0gg0bf-fwup-1.1.0
/nix/store/9hbiyr9p5agp4qp07549dpsz5z0gg0bf-fwup-1.1.0/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/9hbiyr9p5agp4qp07549dpsz5z0gg0bf-fwup-1.1.0
```
