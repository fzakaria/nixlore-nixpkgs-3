From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyunbound: 1.6.0 -> 1.7.3
Date: Tue, 03 Jul 2018 22:28:41 +0000
Message-ID: <42952.c402310145@nixpkgs.nixlore.dev>
In-Reply-To: <42952@nixpkgs.nixlore.dev>
References: <42952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42952#issuecomment-402310145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42952&attempt_id=2edbd992-67e5-4a6c-9603-f0e23f8dad6c)

Attempted: python27Packages.pyunbound

Partial log (click to expand)
```
shrinking /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib/libunbound.so.2.5.11
shrinking /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib/python2.7/site-packages/libunbound.so.2.5.11
shrinking /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib/python2.7/site-packages/libunbound.so.2
shrinking /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib/python2.7/site-packages/libunbound.so
shrinking /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib/python2.7/site-packages/_unbound.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3/lib
patching script interpreter paths in /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3
checking for references to /build in /nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3...
/nix/store/dgjf0293ngmz846d7wbvnxgiw5bd5zxs-pyunbound-1.7.3
```
