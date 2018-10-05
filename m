From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: init at 0.7.3
Date: Fri, 05 Oct 2018 06:37:24 +0000
Message-ID: <47692.c427261413@nixpkgs.nixlore.dev>
In-Reply-To: <47692@nixpkgs.nixlore.dev>
References: <47692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47692#issuecomment-427261413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47692&attempt_id=e1db5b29-01d5-456f-baa6-200aec48fe2a)

Attempted: kubeval

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin
shrinking /nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin/bin/kubeval
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin/bin
patching script interpreter paths in /nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin
checking for references to /build in /nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/2xj47zgp9xblk8mlc0yapc1fnqhpb4r5-kubeval-0.7.3-bin
```
