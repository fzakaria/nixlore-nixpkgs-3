From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: init at 1.1.6
Date: Thu, 08 Nov 2018 10:44:27 +0000
Message-ID: <49900.c436951757@nixpkgs.nixlore.dev>
In-Reply-To: <49900@nixpkgs.nixlore.dev>
References: <49900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49900#issuecomment-436951757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49900&attempt_id=d845f929-a920-4749-a6aa-27715e4b5863)

Attempted: acsccid

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hvwy2bg9869qfxkg9jz6w9cjkpihqmnd-acsccid-1.1.6
shrinking /nix/store/hvwy2bg9869qfxkg9jz6w9cjkpihqmnd-acsccid-1.1.6/pcsc/drivers/ifd-acsccid.bundle/Contents/Linux/libacsccid.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hvwy2bg9869qfxkg9jz6w9cjkpihqmnd-acsccid-1.1.6
checking for references to /build in /nix/store/hvwy2bg9869qfxkg9jz6w9cjkpihqmnd-acsccid-1.1.6...
/nix/store/hvwy2bg9869qfxkg9jz6w9cjkpihqmnd-acsccid-1.1.6
```
