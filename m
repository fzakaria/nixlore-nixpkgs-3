From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NDISWrapper
Date: Fri, 12 Oct 2018 13:11:34 +0000
Message-ID: <47998.c429320446@nixpkgs.nixlore.dev>
In-Reply-To: <47998@nixpkgs.nixlore.dev>
References: <47998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47998#issuecomment-429320446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47998&attempt_id=5e761c8d-a9b1-4e99-b71e-87066f9564a1)

Attempted: linuxPackages.ndiswrapper

Partial log (click to expand)
```
wrong ELF type
shrinking /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/sbin/loadndisdriver
gzipping man pages under /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/lib  /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/sbin
patching script interpreter paths in /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75
checking for references to /build in /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75...
wrong ELF type
moving /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/sbin/* to /nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75/bin
/nix/store/h57fi8985lgk3kwlznmfh6r9vq6f48gv-ndiswrapper-1.62-pre-4.14.75
```
