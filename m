From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqsh: Fix darwin build
Date: Wed, 02 May 2018 22:35:46 +0000
Message-ID: <39883.c386142575@nixpkgs.nixlore.dev>
In-Reply-To: <39883@nixpkgs.nixlore.dev>
References: <39883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39883#issuecomment-386142575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39883&attempt_id=e1c1bb29-9a32-41fd-8859-b2c37f497b1f)

Attempted: sqsh

Partial log (click to expand)
```
make[1]: 'sqsh' is up to date.
make[1]: Leaving directory '/build/sqsh-2.5/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1
shrinking /nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1/bin/sqsh
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1/bin
patching script interpreter paths in /nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1
checking for references to /build in /nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1...
/nix/store/ywglcq7l7cd99yzlgky64mxj8kw39ngi-sqsh-2.5.16.1
```
