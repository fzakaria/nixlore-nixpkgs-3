From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 09:54:01 +0000
Message-ID: <41894.c399389404@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399389404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=3e5a920b-eecd-41d3-914f-b48ac574841a)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8/lib  /nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8/bin
patching script interpreter paths in /nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8
checking for references to /build in /nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8...
wrapping `/nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8/bin/jrnl'...
/nix/store/1sjd7v708brclzmvs1g2pqn4vfz6svcx-jrnl-1.9.8
/nix/store/x64xnj2wvh795m3fq7b0afbh94lzx3m8-pirate-get-0.3.1
/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15
```
