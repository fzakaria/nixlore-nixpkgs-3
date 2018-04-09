From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pipenv: 10.1.2 -> 11.9.0
Date: Mon, 09 Apr 2018 17:21:35 +0000
Message-ID: <38655.c379828270@nixpkgs.nixlore.dev>
In-Reply-To: <38655@nixpkgs.nixlore.dev>
References: <38655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38655#issuecomment-379828270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38655&attempt_id=b34ab99f-1a3f-4c06-be6f-6a3c24afa5ec)

Attempted: pipenv

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lyp1k7xgzhv01bhn7z7jwjlmz9pjn07-pipenv-11.9.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lyp1k7xgzhv01bhn7z7jwjlmz9pjn07-pipenv-11.9.0/bin
patching script interpreter paths in /nix/store/9lyp1k7xgzhv01bhn7z7jwjlmz9pjn07-pipenv-11.9.0
checking for references to /build in /nix/store/9lyp1k7xgzhv01bhn7z7jwjlmz9pjn07-pipenv-11.9.0...
/nix/store/9lyp1k7xgzhv01bhn7z7jwjlmz9pjn07-pipenv-11.9.0
```
