From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: init at 1.1.6
Date: Thu, 08 Nov 2018 10:43:37 +0000
Message-ID: <49900.c436951494@nixpkgs.nixlore.dev>
In-Reply-To: <49900@nixpkgs.nixlore.dev>
References: <49900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49900#issuecomment-436951494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49900&attempt_id=8d7fb94a-64f7-4066-8dc3-0eb8293c5fcf)

Attempted: acsccid

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pcl08d9l9hh1zqkfy6gh3kig6i0kxf1f-acsccid-1.1.6
shrinking /nix/store/pcl08d9l9hh1zqkfy6gh3kig6i0kxf1f-acsccid-1.1.6/pcsc/drivers/ifd-acsccid.bundle/Contents/Linux/libacsccid.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pcl08d9l9hh1zqkfy6gh3kig6i0kxf1f-acsccid-1.1.6
checking for references to /build in /nix/store/pcl08d9l9hh1zqkfy6gh3kig6i0kxf1f-acsccid-1.1.6...
/nix/store/pcl08d9l9hh1zqkfy6gh3kig6i0kxf1f-acsccid-1.1.6
```
