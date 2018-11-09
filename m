From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.0.0 -> 3.0.0.20180802
Date: Fri, 09 Nov 2018 16:08:25 +0000
Message-ID: <50029.c437407774@nixpkgs.nixlore.dev>
In-Reply-To: <50029@nixpkgs.nixlore.dev>
References: <50029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50029#issuecomment-437407774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50029&attempt_id=2e3ed9bd-22c9-4c95-961e-d9c9aef6b62d)

Attempted: pkgsCross.arm-embedded.newlib

Partial log (click to expand)
```
      fi; \
    fi; \
  done; \
fi
make[3]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.20180802-arm-none-eabi.drv-0/newlib-3.0.0.20180802/arm-none-eabi/libgloss'
make[2]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.20180802-arm-none-eabi.drv-0/newlib-3.0.0.20180802/arm-none-eabi/libgloss'
make[1]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.20180802-arm-none-eabi.drv-0/newlib-3.0.0.20180802'
post-installation fixup
arm-none-eabi-strip is /nix/store/prkl6hifd31mfd6xcc3nc2lzr51c77ar-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-strip
patching script interpreter paths in /nix/store/wiccx3cknmhxqljccw0r4mcv0gi2ch56-newlib-3.0.0.20180802-arm-none-eabi
```
