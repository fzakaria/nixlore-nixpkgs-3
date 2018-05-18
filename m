From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Fri, 18 May 2018 19:09:06 +0000
Message-ID: <40725.c390304313@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-390304313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40725&attempt_id=b844d5d0-412f-482f-9b43-5ee81c9a7532)

Attempted: autojump

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1
gzipping man pages under /nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1/bin
patching script interpreter paths in /nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1
/nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1/bin/autojump: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1...
/nix/store/rs3rkd9x7avan09yq40a9jym7gna7w3c-autojump-22.5.1
```
