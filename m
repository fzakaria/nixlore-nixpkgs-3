From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 19:42:01 +0000
Message-ID: <36289.c370257432@nixpkgs.nixlore.dev>
In-Reply-To: <36289@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#issuecomment-370257432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36289&attempt_id=8d1ad953-b492-443c-8b8e-cb5a4b5408fd)

Partial log (click to expand)
```
test -d '/nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/nginx/logs' \
	|| mkdir -p '/nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/nginx/logs'
make[2]: Leaving directory '/private/tmp/nix-build-openresty-1.13.6.1.drv-0/openresty-1.13.6.1/build/nginx-1.13.6'
make[1]: Leaving directory '/private/tmp/nix-build-openresty-1.13.6.1.drv-0/openresty-1.13.6.1/build/nginx-1.13.6'
mkdir -p /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/site/lualib /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/site/pod /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/site/manifest
ln -sf /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/nginx/sbin/nginx /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/bin/openresty
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1/bin
patching script interpreter paths in /nix/store/3fj9my9ycw5580w9ci4nfh124p6qzv9v-openresty-1.13.6.1
```
