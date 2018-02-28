From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclap: 1.2.1 -> 1.2.2
Date: Wed, 28 Feb 2018 04:39:17 +0000
Message-ID: <36045.c369119407@nixpkgs.nixlore.dev>
In-Reply-To: <36045@nixpkgs.nixlore.dev>
References: <36045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36045#issuecomment-369119407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36045&attempt_id=0e5c318f-439e-465a-b8e9-d14c4b8cfd1b)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/mkdir -p '/nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2/lib/pkgconfig'
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 tclap.pc '/nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2/lib/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-tclap-1.2.2.drv-0/tclap-1.2.2'
make[1]: Leaving directory '/tmp/nix-build-tclap-1.2.2.drv-0/tclap-1.2.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2/lib 
patching script interpreter paths in /nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2
checking for references to /tmp/nix-build-tclap-1.2.2.drv-0 in /nix/store/91iz6pnbmjn0lc0f6iyy22wavngbbxhm-tclap-1.2.2...
```
