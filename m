From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.3 -> 0.8.4
Date: Thu, 20 Sep 2018 18:13:18 +0000
Message-ID: <47022.c423281600@nixpkgs.nixlore.dev>
In-Reply-To: <47022@nixpkgs.nixlore.dev>
References: <47022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47022#issuecomment-423281600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47022&attempt_id=cae70e06-4099-4ca1-91d2-af8f4b5ad83c)

Attempted: lnav

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lnav-0.8.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4
shrinking /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4/bin/lnav
gzipping man pages under /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4/bin
patching script interpreter paths in /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4
checking for references to /build in /nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4...
/nix/store/s1pvc1b78fhz31s2322ign42j8p39jmb-lnav-0.8.4
```
