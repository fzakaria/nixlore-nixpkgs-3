From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.7.0 -> 6.8.0
Date: Wed, 03 Oct 2018 11:48:10 +0000
Message-ID: <47736.c426607463@nixpkgs.nixlore.dev>
In-Reply-To: <47736@nixpkgs.nixlore.dev>
References: <47736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47736#issuecomment-426607463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47736&attempt_id=aa73700a-f0b1-4291-9ed2-43fc92d37ac5)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0/lib  /nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0/bin
patching script interpreter paths in /nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0
/nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0...
/nix/store/myw06rraz02k5s6xdmpqgrl5s08a88dv-pmd-6.8.0
```
