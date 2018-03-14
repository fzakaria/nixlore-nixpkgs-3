From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.309 -> 0.310
Date: Wed, 14 Mar 2018 19:10:48 +0000
Message-ID: <37007.c373141236@nixpkgs.nixlore.dev>
In-Reply-To: <37007@nixpkgs.nixlore.dev>
References: <37007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37007#issuecomment-373141236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37007&attempt_id=98d8b476-8313-4dc7-8bcc-fbddc09f9cba)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310/lib
patching script interpreter paths in /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310
checking for references to /build in /nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310...
/nix/store/1a6lg43mx8xl4sljbnrxlm0l920g62kr-hwdata-0.310
```
