From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtouch: 1.1.0 -> 1.3.0
Date: Wed, 28 Feb 2018 05:07:14 +0000
Message-ID: <36086.c369123126@nixpkgs.nixlore.dev>
In-Reply-To: <36086@nixpkgs.nixlore.dev>
References: <36086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36086#issuecomment-369123126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36086&attempt_id=1ce487ff-4548-44a9-8d45-eff4ed5e1c28)

Partial log (click to expand)
```
install -m 0644 vmtouch.8 /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0/share/man/man8/vmtouch.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0
shrinking /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0/bin/vmtouch
gzipping man pages under /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0/bin 
patching script interpreter paths in /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0
checking for references to /tmp/nix-build-vmtouch-git-1.3.0.drv-0 in /nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0...
/nix/store/jqmzz76b0s6bchm35ijpyaa9j4x7863g-vmtouch-git-1.3.0
```
