From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 13 Feb 2018 22:11:50 +0000
Message-ID: <33708.c365422734@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365422734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=3c8a5814-23a3-477b-9cc2-00dffe5cc39d)

Partial log (click to expand)
```
	|| mkdir -p '/nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2/logs'
test -d '/nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2/html' \
	|| cp -R html '/nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2'
test -d '/nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2/logs' \
	|| mkdir -p '/nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.12.2.drv-0/nginx-1.12.2'
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2/bin
patching script interpreter paths in /nix/store/mddwj2kacypkxxkl0gvk2wchymipx4r4-nginx-1.12.2
```
