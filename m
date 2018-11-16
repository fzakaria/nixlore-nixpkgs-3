From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd : use correct path for read/write configuration
Date: Fri, 16 Nov 2018 23:51:07 +0000
Message-ID: <50478.c439563179@nixpkgs.nixlore.dev>
In-Reply-To: <50478@nixpkgs.nixlore.dev>
References: <50478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50478#issuecomment-439563179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50478&attempt_id=965afcfa-d3bd-4dde-bc75-4acbef8efb69)

Attempted: fprintd

Partial log (click to expand)
```
shrinking /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/bin/fprintd-enroll
shrinking /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/bin/fprintd-verify
shrinking /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/lib/security/pam_fprintd.so
shrinking /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/libexec/fprintd
gzipping man pages under /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/lib  /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/libexec  /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0/bin
patching script interpreter paths in /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0
checking for references to /build in /nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0...
/nix/store/25s3hf6cg5rgczp4lmlhsyvzr903xn9s-fprintd-0.8.0
```
