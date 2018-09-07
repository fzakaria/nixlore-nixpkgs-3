From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 14:50:00 +0000
Message-ID: <46186.c419463832@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419463832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=173f67f2-8bd1-4534-b16e-2af0481971fe)

Attempted: python36Packages.selectors2, python27Packages.selectors2, python27Packages.ncclient

Partial log (click to expand)
```
/build/ncclient-0.6.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zx755zy32k42mpwn2zlwqqwjc0lfykzk-python2.7-ncclient-0.6.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx755zy32k42mpwn2zlwqqwjc0lfykzk-python2.7-ncclient-0.6.2/lib
patching script interpreter paths in /nix/store/zx755zy32k42mpwn2zlwqqwjc0lfykzk-python2.7-ncclient-0.6.2
checking for references to /build in /nix/store/zx755zy32k42mpwn2zlwqqwjc0lfykzk-python2.7-ncclient-0.6.2...
/nix/store/fm5wc0a7s6l45d2ppficg6yizvgchkyv-python3.6-selectors2-2.0.1
/nix/store/7naxv4km18i22c2k3wyqzfp05s2dp83b-python2.7-selectors2-2.0.1
/nix/store/zx755zy32k42mpwn2zlwqqwjc0lfykzk-python2.7-ncclient-0.6.2
```
