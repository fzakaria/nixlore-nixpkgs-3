From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.36.1 -> 0.37.0
Date: Sun, 20 May 2018 20:32:38 +0000
Message-ID: <40833.c390510233@nixpkgs.nixlore.dev>
In-Reply-To: <40833@nixpkgs.nixlore.dev>
References: <40833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40833#issuecomment-390510233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40833&attempt_id=5faed70e-84e9-4403-8565-e24265d0c992)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0
shrinking /nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0/bin/.bindgen-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0/bin
patching script interpreter paths in /nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0
checking for references to /build in /nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0...
/nix/store/y7lbrcpy05c1br43257fj056p6vf269l-rust-bindgen-0.37.0
```
