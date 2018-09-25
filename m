From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.4.29 -> 1.4.30
Date: Tue, 25 Sep 2018 15:03:08 +0000
Message-ID: <47332.c424380722@nixpkgs.nixlore.dev>
In-Reply-To: <47332@nixpkgs.nixlore.dev>
References: <47332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47332#issuecomment-424380722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47332&attempt_id=b5c69a3b-8ca8-4dd3-b6f1-64c1d226bf63)

Attempted: ccid

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/ccid-1.4.30'
make[1]: Leaving directory '/build/ccid-1.4.30'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6vq17k5xgii19g2g9bclcvpcw82lj1f-ccid-1.4.30
shrinking /nix/store/l6vq17k5xgii19g2g9bclcvpcw82lj1f-ccid-1.4.30/pcsc/drivers/ifd-ccid.bundle/Contents/Linux/libccid.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l6vq17k5xgii19g2g9bclcvpcw82lj1f-ccid-1.4.30
checking for references to /build in /nix/store/l6vq17k5xgii19g2g9bclcvpcw82lj1f-ccid-1.4.30...
/nix/store/l6vq17k5xgii19g2g9bclcvpcw82lj1f-ccid-1.4.30
```
