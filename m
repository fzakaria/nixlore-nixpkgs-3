From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 22.0 -> 24.0
Date: Sun, 18 Nov 2018 20:07:46 +0000
Message-ID: <50606.c439721630@nixpkgs.nixlore.dev>
In-Reply-To: <50606@nixpkgs.nixlore.dev>
References: <50606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50606#issuecomment-439721630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50606&attempt_id=b8fa8cef-c490-43c7-b028-c147389e7084)

Attempted: python2Packages.twine, python3Packages.twine

Partial log (click to expand)
```
/build/twine-1.12.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1/lib  /nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1/bin
patching script interpreter paths in /nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1
checking for references to /build in /nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1...
wrapping `/nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1/bin/twine'...
/nix/store/rcm54h3k8lbypf6nfgr8dk2n1blyg1pg-python2.7-twine-1.12.1
/nix/store/8yyn2q12ckp4ipva1ddaiaic2x3zfmna-python3.6-twine-1.12.1
```
