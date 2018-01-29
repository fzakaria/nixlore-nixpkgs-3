From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyrseas: init at 0.8.0
Date: Mon, 29 Jan 2018 17:15:26 +0000
Message-ID: <34225.r92282246@nixpkgs.nixlore.dev>
In-Reply-To: <34225@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225#pullrequestreview-92282246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34225)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0/lib  /nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0/bin 
patching script interpreter paths in /nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0
checking for references to /tmp/nix-build-pyrseas-0.8.0.drv-0 in /nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0...
wrapping `/nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0/bin/dbaugment'...
wrapping `/nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0/bin/dbtoyaml'...
wrapping `/nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0/bin/yamltodb'...
/nix/store/hj7byq7fhnv4a38zsdi5zrn2xwddmp3c-pyrseas-0.8.0
```
