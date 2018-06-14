From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoken: 0.90 -> 0.92
Date: Thu, 14 Jun 2018 04:37:48 +0000
Message-ID: <41960.c397167919@nixpkgs.nixlore.dev>
In-Reply-To: <41960@nixpkgs.nixlore.dev>
References: <41960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41960#issuecomment-397167919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41960&attempt_id=357796c3-9243-45a1-b6bc-3c470a9ab4b9)

Attempted: stoken

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92
shrinking /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/bin/stoken-gui
shrinking /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/bin/stoken
shrinking /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/lib/libstoken.so.1.3.0
gzipping man pages under /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/lib  /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92/bin
patching script interpreter paths in /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92
checking for references to /build in /nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92...
/nix/store/bmb2i3mnyh8dzclf7w7f2w2rk1c01fiz-stoken-0.92
```
