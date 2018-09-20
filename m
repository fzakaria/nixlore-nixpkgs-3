From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.17 -> 1.2.18
Date: Thu, 20 Sep 2018 17:15:17 +0000
Message-ID: <47014.c423262897@nixpkgs.nixlore.dev>
In-Reply-To: <47014@nixpkgs.nixlore.dev>
References: <47014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47014#issuecomment-423262897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47014&attempt_id=61715085-6030-4b56-a634-bfd9399c8349)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.18'
make[1]: Leaving directory '/build/librelp-1.2.18'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18
shrinking /nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18/lib/librelp.so.0.4.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18/lib
patching script interpreter paths in /nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18
checking for references to /build in /nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18...
/nix/store/df9xhqy27dyczhg6axmmvhjkp86fcgyn-librelp-1.2.18
```
