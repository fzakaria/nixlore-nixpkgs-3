From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.14.50 -> 1.15.10; fix build
Date: Sun, 29 Apr 2018 16:46:19 +0000
Message-ID: <39678.c385264519@nixpkgs.nixlore.dev>
In-Reply-To: <39678@nixpkgs.nixlore.dev>
References: <39678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39678#issuecomment-385264519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39678&attempt_id=6b52fd78-fab4-45d0-8de2-c6c46cc85f4c)

Attempted: awscli

Partial log (click to expand)
```
Successfully installed awscli-1.15.10
/build/awscli-1.15.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10/lib  /nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10/bin
patching script interpreter paths in /nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10
checking for references to /build in /nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10...
wrapping `/nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10/bin/aws'...
wrapping `/nix/store/72dr6hfp0cdpkwgkmr8da0l48cxfslwp-awscli-1.15.10/bin/aws_completer'...
```
