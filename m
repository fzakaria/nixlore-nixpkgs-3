From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.8 -> 1.0.9
Date: Fri, 26 Oct 2018 23:14:23 +0000
Message-ID: <49142.c433566942@nixpkgs.nixlore.dev>
In-Reply-To: <49142@nixpkgs.nixlore.dev>
References: <49142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49142#issuecomment-433566942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49142&attempt_id=5068db2a-4a6c-4e3d-8976-6160267de596)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin
shrinking /nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin/bin/kustomize
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin/bin
patching script interpreter paths in /nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin
checking for references to /build in /nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/w1jaab4b8mvlh5ai8djrs9wxljy5glwd-kustomize-1.0.9-bin
```
