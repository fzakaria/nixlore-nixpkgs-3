From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverjpeg: 2.6.2 -> 2.6.3
Date: Thu, 20 Sep 2018 12:17:21 +0000
Message-ID: <46967.c423161461@nixpkgs.nixlore.dev>
In-Reply-To: <46967@nixpkgs.nixlore.dev>
References: <46967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46967#issuecomment-423161461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46967&attempt_id=08e21ed9-42b4-4eec-86ad-15952139dd48)

Attempted: recoverjpeg

Partial log (click to expand)
```
shrinking /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/bin/recovermov
shrinking /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/bin/recoverjpeg
gzipping man pages under /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/bin
patching script interpreter paths in /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3
/nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/bin/remove-duplicates: interpreter directive changed from " /usr/bin/python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3/bin/sort-pictures: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3...
/nix/store/x8gyrpj4h2c8hkc0rc8056pxgjgxapwf-recoverjpeg-2.6.3
```
