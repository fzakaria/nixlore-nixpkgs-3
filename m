From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral: init at 2018-09-24; nheko: 0.5.0 -> 0.6.0 and bump dep mtxclient
Date: Tue, 25 Sep 2018 21:04:46 +0000
Message-ID: <47365.c424501112@nixpkgs.nixlore.dev>
In-Reply-To: <47365@nixpkgs.nixlore.dev>
References: <47365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47365#issuecomment-424501112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47365&attempt_id=98c98d24-8bfe-403b-80a9-16bcda982ffd)

Attempted: mtxclient, nheko, spectral

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0
shrinking /nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0/bin/nheko
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0/bin
patching script interpreter paths in /nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0
checking for references to /build in /nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0...
postPatchMkspecs
/nix/store/7x5hzgcrmyw0lyiw01mr6ybl4534rjyd-mtxclient-0.2.0
/nix/store/wwf3pm7gmslwgr99gmsv6017hdqxq03k-nheko-0.6.0
/nix/store/hkqpwrj5njvdjk48w6mpslfigxa2cb5p-spectral-2018-09-24
```
