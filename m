From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.2.0 -> 0.3.0
Date: Wed, 09 May 2018 07:36:15 +0000
Message-ID: <40206.c387649248@nixpkgs.nixlore.dev>
In-Reply-To: <40206@nixpkgs.nixlore.dev>
References: <40206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40206#issuecomment-387649248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40206&attempt_id=5cbf5ee8-f1a8-4ab8-ae8e-9d2645fbd508)

Attempted: bat

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0
shrinking /nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0/bin/bat
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0/bin
patching script interpreter paths in /nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0
checking for references to /build in /nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0...
/nix/store/i625s0pfvmn60hb5alwbvslfwv0pqacp-bat-0.3.0
```
