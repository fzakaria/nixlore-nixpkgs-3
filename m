From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: 0.10.5 -> 0.10.6
Date: Tue, 19 Jun 2018 17:22:04 +0000
Message-ID: <42251.c398478459@nixpkgs.nixlore.dev>
In-Reply-To: <42251@nixpkgs.nixlore.dev>
References: <42251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42251#issuecomment-398478459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42251&attempt_id=94e85db3-513a-4793-9869-0a2380a5ab0c)

Attempted: kcgi

Partial log (click to expand)
```
moving /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/man to /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6
shrinking /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/sbin/kfcgi
gzipping man pages under /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/lib  /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/sbin
patching script interpreter paths in /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6
checking for references to /build in /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6...
moving /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/sbin/* to /nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6/bin
/nix/store/zfgvy8w6832756z0mybwrpxznnr39pqg-kcgi-0.10.6
```
