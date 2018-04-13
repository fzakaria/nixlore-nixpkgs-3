From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.0
Date: Fri, 13 Apr 2018 09:46:46 +0000
Message-ID: <38894.c381084501@nixpkgs.nixlore.dev>
In-Reply-To: <38894@nixpkgs.nixlore.dev>
References: <38894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38894#issuecomment-381084501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38894&attempt_id=3d59310a-050a-4804-b965-9c3030ed8f48)

Attempted: log4cplus

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/73rqzrdr8r8bjg3hjdp9ahv2d4my8i8n-log4cplus-2.0.0/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 log4cplus.pc '/nix/store/73rqzrdr8r8bjg3hjdp9ahv2d4my8i8n-log4cplus-2.0.0/lib/pkgconfig'
make[3]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.0.drv-0/log4cplus-2.0.0'
make[2]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.0.drv-0/log4cplus-2.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.0.drv-0/log4cplus-2.0.0'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/73rqzrdr8r8bjg3hjdp9ahv2d4my8i8n-log4cplus-2.0.0/lib
patching script interpreter paths in /nix/store/73rqzrdr8r8bjg3hjdp9ahv2d4my8i8n-log4cplus-2.0.0
/nix/store/73rqzrdr8r8bjg3hjdp9ahv2d4my8i8n-log4cplus-2.0.0
```
