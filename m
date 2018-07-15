From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.5 -> 1.6
Date: Sun, 15 Jul 2018 05:19:31 +0000
Message-ID: <43554.c405068132@nixpkgs.nixlore.dev>
In-Reply-To: <43554@nixpkgs.nixlore.dev>
References: <43554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43554#issuecomment-405068132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43554&attempt_id=22218a03-3a4e-4345-a269-5870bb5ca563)

Attempted: radare2-cutter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6
shrinking /nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6/bin/Cutter
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6/bin
patching script interpreter paths in /nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6
checking for references to /build in /nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/2qhsphbigzd2c67wff2mm2q63ky0cw1v-radare2-cutter-1.6
```
