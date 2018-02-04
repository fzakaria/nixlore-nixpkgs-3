From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.300 -> 0.308
Date: Sun, 04 Feb 2018 12:33:51 +0000
Message-ID: <34579.c362903459@nixpkgs.nixlore.dev>
In-Reply-To: <34579@nixpkgs.nixlore.dev>
References: <34579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34579#issuecomment-362903459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34579&attempt_id=57fa2e6a-c88a-4d46-b246-cb9b2c37a32b)

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308/lib
patching script interpreter paths in /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308
checking for references to /build in /nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308...
/nix/store/5nl99sy75gxcbbydm368l09c70kygsm0-hwdata-0.308
```
