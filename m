From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skhd: init at 0.0.10
Date: Mon, 05 Mar 2018 20:14:50 +0000
Message-ID: <36351.c370549547@nixpkgs.nixlore.dev>
In-Reply-To: <36351@nixpkgs.nixlore.dev>
References: <36351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36351#issuecomment-370549547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36351&attempt_id=7675a3a2-3986-4aea-8fef-7b91c6d4df94)

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash BUILD_PATH=\$\(out\)/bin
rm -rf /nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10/bin
mkdir -p /nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10/bin
clang src/skhd.c -std=c99 -O3 -framework Carbon -o /nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10/bin/skhd
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10/bin
patching script interpreter paths in /nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10
/nix/store/cql8ca1h9fai4lixz03mhn2vngvg4va9-skhd-0.0.10
```
