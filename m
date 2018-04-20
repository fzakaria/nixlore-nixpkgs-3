From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-visualizer: 1.6 -> 1.7
Date: Fri, 20 Apr 2018 14:53:43 +0000
Message-ID: <39256.c383122326@nixpkgs.nixlore.dev>
In-Reply-To: <39256@nixpkgs.nixlore.dev>
References: <39256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39256#issuecomment-383122326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39256&attempt_id=426706ce-b56d-4070-8353-94addfd32404)

Attempted: cli-visualizer

Partial log (click to expand)
```
             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7
shrinking /nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7/bin/.vis-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7/bin
patching script interpreter paths in /nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7
checking for references to /build in /nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7...
/nix/store/g7xi95kxnfpl46xwhkmgzblhnzqb6zxl-cli-visualizer-1.7
```
