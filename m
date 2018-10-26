From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.3 -> 1.8.4, drop included patch \o/
Date: Fri, 26 Oct 2018 18:53:48 +0000
Message-ID: <49177.c433509266@nixpkgs.nixlore.dev>
In-Reply-To: <49177@nixpkgs.nixlore.dev>
References: <49177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49177#issuecomment-433509266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49177&attempt_id=ef96166b-1bbf-498f-84e8-35a0732f3225)

Attempted: libgcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vp6kwm9rar1gyi8z9zqcsxksjzrj6g3z-libgcrypt-1.8.4/lib
patching script interpreter paths in /nix/store/vp6kwm9rar1gyi8z9zqcsxksjzrj6g3z-libgcrypt-1.8.4
gzipping man pages under /nix/store/0lnnqcb27gnav2shl728i80dbw0v5cy0-libgcrypt-1.8.4-dev/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0lnnqcb27gnav2shl728i80dbw0v5cy0-libgcrypt-1.8.4-dev/bin
patching script interpreter paths in /nix/store/0lnnqcb27gnav2shl728i80dbw0v5cy0-libgcrypt-1.8.4-dev
/nix/store/0lnnqcb27gnav2shl728i80dbw0v5cy0-libgcrypt-1.8.4-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fnj2mwd7sl7v9vmp7jpvyilavc3dxp37-libgcrypt-1.8.4-info
/nix/store/vp6kwm9rar1gyi8z9zqcsxksjzrj6g3z-libgcrypt-1.8.4
```
