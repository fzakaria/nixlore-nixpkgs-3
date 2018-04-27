From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 5.6.35 -> 5.6.36, 7.0.29 -> 7.0.30, 7.1.16 -> 7.1.17
Date: Fri, 27 Apr 2018 07:49:31 +0000
Message-ID: <39591.c384893594@nixpkgs.nixlore.dev>
In-Reply-To: <39591@nixpkgs.nixlore.dev>
References: <39591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39591#issuecomment-384893594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39591&attempt_id=0369e8b5-1603-4d5c-9f00-cde444a7f1f6)

Attempted: php56, php70, php71

Partial log (click to expand)
```
/nix/store/kj18mzkv42sn7mlxn3hs8bk2rvmiszq7-php-7.1.17/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kj18mzkv42sn7mlxn3hs8bk2rvmiszq7-php-7.1.17...
moving /nix/store/kj18mzkv42sn7mlxn3hs8bk2rvmiszq7-php-7.1.17/sbin/* to /nix/store/kj18mzkv42sn7mlxn3hs8bk2rvmiszq7-php-7.1.17/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/23gv992491pjd36cvx29f1026szrskpj-php-7.1.17-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/23gv992491pjd36cvx29f1026szrskpj-php-7.1.17-dev
checking for references to /build in /nix/store/23gv992491pjd36cvx29f1026szrskpj-php-7.1.17-dev...
/nix/store/xc1xld3zkhlfqwbl071a19alyr5q5rli-php-5.6.36
/nix/store/8y04x75k9gw59g8cxwdcl56jx9j1ivgi-php-7.0.30
/nix/store/kj18mzkv42sn7mlxn3hs8bk2rvmiszq7-php-7.1.17
```
