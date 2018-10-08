From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.1.0 -> 3.2.1
Date: Mon, 08 Oct 2018 17:28:53 +0000
Message-ID: <48061.c427916650@nixpkgs.nixlore.dev>
In-Reply-To: <48061@nixpkgs.nixlore.dev>
References: <48061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48061#issuecomment-427916650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48061&attempt_id=3e3573ed-ccd3-495d-9b2c-367e3896da7d)

Attempted: ocamlPackages.merlin

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/doc to /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1
shrinking /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/bin/ocamlmerlin
shrinking /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/bin/ocamlmerlin-server
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/lib  /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1/bin
patching script interpreter paths in /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1
checking for references to /build in /nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1...
/nix/store/ja18ywpji2wifdl8vm9a0q2wpk7hp1ac-merlin-3.2.1
```
