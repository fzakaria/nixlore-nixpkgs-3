From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1653 -> 1685
Date: Thu, 03 May 2018 17:31:01 +0000
Message-ID: <39935.c386374281@nixpkgs.nixlore.dev>
In-Reply-To: <39935@nixpkgs.nixlore.dev>
References: <39935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39935#issuecomment-386374281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39935&attempt_id=bd2fbd2c-7a4d-4f9f-a44c-cf277e7d0042)

Attempted: jwm

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685
shrinking /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685/bin/jwm
gzipping man pages under /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685/bin
patching script interpreter paths in /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685
checking for references to /build in /nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685...
/nix/store/3n2mfn0fx8n0bvjc7sr1lqhhjsrh87cg-jwm-1685
```
