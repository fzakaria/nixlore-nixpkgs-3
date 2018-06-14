From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.1 -> 0.5.2
Date: Thu, 14 Jun 2018 06:05:21 +0000
Message-ID: <41967.c397181460@nixpkgs.nixlore.dev>
In-Reply-To: <41967@nixpkgs.nixlore.dev>
References: <41967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41967#issuecomment-397181460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41967&attempt_id=9501b3ab-7429-4ce3-ab63-5639ff32f1c3)

Attempted: qjackctl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2
shrinking /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2/bin/qjackctl
gzipping man pages under /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2/bin
patching script interpreter paths in /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2
checking for references to /build in /nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/33vv5dahzak40dz8dz3jhl8djhynd3ic-qjackctl-0.5.2
```
