From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Sat, 21 Apr 2018 19:41:25 +0000
Message-ID: <39109.c383324619@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109#issuecomment-383324619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39109&attempt_id=7d7f6f91-0f70-4d70-9817-d8b6a74dd4de)

Attempted: xxHash

Partial log (click to expand)
```
gzipping man pages under /nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222/lib  /nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222/bin
patching script interpreter paths in /nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222
checking for references to /build in /nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222...
shrinking RPATHs of ELF executables and libraries in /nix/store/3pg0zydxwai5zdff6avlgdik7w09v2si-xxHash-0.6.4.20171222-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3pg0zydxwai5zdff6avlgdik7w09v2si-xxHash-0.6.4.20171222-dev
checking for references to /build in /nix/store/3pg0zydxwai5zdff6avlgdik7w09v2si-xxHash-0.6.4.20171222-dev...
/nix/store/ymf6mwad16dq0i6qdkgw4d5671yv3slm-xxHash-0.6.4.20171222
```
