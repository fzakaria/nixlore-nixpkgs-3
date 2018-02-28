From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0 -> 2.0.4
Date: Wed, 28 Feb 2018 18:44:18 +0000
Message-ID: <36099.c369340502@nixpkgs.nixlore.dev>
In-Reply-To: <36099@nixpkgs.nixlore.dev>
References: <36099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36099#issuecomment-369340502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36099&attempt_id=513a085e-cb90-4bef-8cbf-86d5a94897c8)

Partial log (click to expand)
```
shrinking /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/lib/yaws-2.0.4/priv/epam
shrinking /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/lib/yaws-2.0.4/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/lib/yaws-2.0.4/priv/lib/setuid_drv.so
gzipping man pages under /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/lib  /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/bin
patching script interpreter paths in /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4
/nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4...
/nix/store/qfplw42p1fkl8ydf4zhn50qy5jz88jm2-yaws-2.0.4
```
