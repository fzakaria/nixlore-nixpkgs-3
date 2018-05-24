From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.1 -> 0.1.2
Date: Thu, 24 May 2018 06:46:04 +0000
Message-ID: <41002.c391607159@nixpkgs.nixlore.dev>
In-Reply-To: <41002@nixpkgs.nixlore.dev>
References: <41002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41002#issuecomment-391607159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41002&attempt_id=4323faf2-9c3d-4d6a-b9c2-772983e2ad6e)

Attempted: nix-du

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2
shrinking /nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2/bin/nix-du
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2/bin
patching script interpreter paths in /nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2
checking for references to /build in /nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2...
/nix/store/i3fj9yg8cadkc7dxr3qljcwjkl6643qp-nix-du-0.1.2
```
