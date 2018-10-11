From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Thu, 11 Oct 2018 13:20:34 +0000
Message-ID: <47631.c428952466@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-428952466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=60123bdb-95ad-4882-9d1d-3f50320b84e2)

Attempted: cozy

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3/bin/com.github.geigi.cozy
Wrapping program /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3/bin/cozy
shrinking RPATHs of ELF executables and libraries in /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3/lib  /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3/bin
patching script interpreter paths in /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3
checking for references to /build in /nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3...
wrapping `/nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3/bin/.com.github.geigi.cozy-wrapped'...
/nix/store/snx5s4pyyq21m0gggvb0yz97wk5hdn4m-cozy-0.6.3
```
