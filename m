From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.stdpp: init at 1.1
Date: Tue, 15 May 2018 21:19:31 +0000
Message-ID: <40571.c389317067@nixpkgs.nixlore.dev>
In-Reply-To: <40571@nixpkgs.nixlore.dev>
References: <40571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40571#issuecomment-389317067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40571&attempt_id=9723b8e2-27d5-4ba3-b4cc-b2cd46c02f9e)

Attempted: coqPackages_8_8.stdpp, coqPackages_8_7.stdpp, coqPackages_8_6.stdpp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jv8cpb3vlh88w3mv148jc2ls43rmc7ic-coq8.8-stdpp-1.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jv8cpb3vlh88w3mv148jc2ls43rmc7ic-coq8.8-stdpp-1.1/lib
patching script interpreter paths in /nix/store/jv8cpb3vlh88w3mv148jc2ls43rmc7ic-coq8.8-stdpp-1.1
checking for references to /build in /nix/store/jv8cpb3vlh88w3mv148jc2ls43rmc7ic-coq8.8-stdpp-1.1...
/nix/store/jv8cpb3vlh88w3mv148jc2ls43rmc7ic-coq8.8-stdpp-1.1
/nix/store/h8wmiijz5k2z4ckiygyl4pv70lcq0c9i-coq8.7-stdpp-1.1
/nix/store/8vn8p8rph2324s3yq0ah8r5ma2jaql36-coq8.6-stdpp-1.1
```
