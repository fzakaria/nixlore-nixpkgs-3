From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.stdpp: init at 1.1
Date: Tue, 15 May 2018 21:20:31 +0000
Message-ID: <40571.c389317316@nixpkgs.nixlore.dev>
In-Reply-To: <40571@nixpkgs.nixlore.dev>
References: <40571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40571#issuecomment-389317316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40571&attempt_id=135094cb-0345-4d11-9749-634385ae68cf)

Attempted: coqPackages_8_8.stdpp, coqPackages_8_7.stdpp, coqPackages_8_6.stdpp

Partial log (click to expand)
```
Makefile.coq:387: warning: ignoring old recipe for target 'quick2vo'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0a7i9kk698kf6p9jh0lkp2rhhl62jpi2-coq8.8-stdpp-1.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0a7i9kk698kf6p9jh0lkp2rhhl62jpi2-coq8.8-stdpp-1.1/lib
patching script interpreter paths in /nix/store/0a7i9kk698kf6p9jh0lkp2rhhl62jpi2-coq8.8-stdpp-1.1
checking for references to /build in /nix/store/0a7i9kk698kf6p9jh0lkp2rhhl62jpi2-coq8.8-stdpp-1.1...
[31;1merror:[0m build of '/nix/store/xg91yl1dykzvixby4nz3qp8y1jpawdl7-coq8.6-stdpp-1.1.drv' failed
```
