From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: explicitly use gfortran6
Date: Fri, 23 Feb 2018 16:37:42 +0000
Message-ID: <35404.c368062993@nixpkgs.nixlore.dev>
In-Reply-To: <35404@nixpkgs.nixlore.dev>
References: <35404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35404#issuecomment-368062993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35404&attempt_id=730c9601-c18b-4906-a11e-f94483e1e3b2)

Partial log (click to expand)
```
  build directory: /nix/store/40r0l6as0zk9993fqiwbxid4cba4xd85-sage-8.1/var/tmp/sage/build/mpir-3.0.0-644faf502c56f97d9accd301965fc57d6ec70868

The build directory may contain configuration files and other potentially
helpful information. WARNING: if you now run 'make' again, the build
directory will, by default, be deleted. Set the environment variable
SAGE_KEEP_BUILT_SPKGS to 'yes' to prevent this.

make: *** [Makefile:18: all-build] Error 1
builder for '/nix/store/xigly4kfk43c3ckv6yvj30chda4dvxnx-sage-8.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/xigly4kfk43c3ckv6yvj30chda4dvxnx-sage-8.1.drv' failed
```
