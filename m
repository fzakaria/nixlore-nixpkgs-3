From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cryptsetup: 2.0.2 -> 2.0.3. Also, add upstream libressl-2.7 patch.
Date: Wed, 20 Jun 2018 13:40:38 +0000
Message-ID: <42200.c398752099@nixpkgs.nixlore.dev>
In-Reply-To: <42200@nixpkgs.nixlore.dev>
References: <42200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42200#issuecomment-398752099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42200&attempt_id=eada9275-33f8-4573-9fc0-3bb334179820)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/sbin/veritysetup
shrinking /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/sbin/integritysetup
shrinking /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/sbin/cryptsetup-reencrypt
gzipping man pages under /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/lib  /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/sbin
patching script interpreter paths in /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3
checking for references to /build in /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3...
moving /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/sbin/* to /nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3/bin
/nix/store/jbbqzfdp1944gxf2kxp3ryj3036m7jwn-cryptsetup-2.0.3
```
