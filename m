From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 07:03:56 +0000
Message-ID: <46186.c419343700@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419343700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=981a71a4-dc4f-4a3d-876c-b1042e0f077d)

Attempted: python27Packages.ncclient

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.ncclient

Partial log (click to expand)
```
Installing collected packages: ncclient
Successfully installed ncclient-0.6.2
/build/ncclient-0.6.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ijrbwffymwhlqxy4dbv18hmq2x178kyv-python2.7-ncclient-0.6.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijrbwffymwhlqxy4dbv18hmq2x178kyv-python2.7-ncclient-0.6.2/lib
patching script interpreter paths in /nix/store/ijrbwffymwhlqxy4dbv18hmq2x178kyv-python2.7-ncclient-0.6.2
checking for references to /build in /nix/store/ijrbwffymwhlqxy4dbv18hmq2x178kyv-python2.7-ncclient-0.6.2...
/nix/store/ijrbwffymwhlqxy4dbv18hmq2x178kyv-python2.7-ncclient-0.6.2
```
