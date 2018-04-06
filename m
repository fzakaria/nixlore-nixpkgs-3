From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 21:06:56 +0000
Message-ID: <38528.c379379133@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379379133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=4edd8b8e-97c1-4a55-ae20-3b1938cde751)

Attempted: libedit

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cddsdz8lb0xc3wzbjh3msib23f2qciz6-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/cddsdz8lb0xc3wzbjh3msib23f2qciz6-libedit-20170329-3.1
checking for references to /build in /nix/store/cddsdz8lb0xc3wzbjh3msib23f2qciz6-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/9va0nxdkq4mlpcjdnmmpi8b2b7jwrq3f-libedit-20170329-3.1-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9va0nxdkq4mlpcjdnmmpi8b2b7jwrq3f-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/9va0nxdkq4mlpcjdnmmpi8b2b7jwrq3f-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/9va0nxdkq4mlpcjdnmmpi8b2b7jwrq3f-libedit-20170329-3.1-dev...
/nix/store/cddsdz8lb0xc3wzbjh3msib23f2qciz6-libedit-20170329-3.1
```
