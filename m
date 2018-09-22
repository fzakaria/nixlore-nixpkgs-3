From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.1 -> 1.5.2
Date: Sat, 22 Sep 2018 18:46:20 +0000
Message-ID: <47178.c423764990@nixpkgs.nixlore.dev>
In-Reply-To: <47178@nixpkgs.nixlore.dev>
References: <47178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47178#issuecomment-423764990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47178&attempt_id=62fbc1d8-dd04-4a96-9153-856aa6c6e303)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxspisgf3nv1pz04zzw3myz7sxb10qqg-epoxy-1.5.2/lib
patching script interpreter paths in /nix/store/xxspisgf3nv1pz04zzw3myz7sxb10qqg-epoxy-1.5.2
checking for references to /build in /nix/store/xxspisgf3nv1pz04zzw3myz7sxb10qqg-epoxy-1.5.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/n3clykdhfslc3z8xrl0z3fv5wx2mqv5f-epoxy-1.5.2-dev
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3clykdhfslc3z8xrl0z3fv5wx2mqv5f-epoxy-1.5.2-dev/lib
patching script interpreter paths in /nix/store/n3clykdhfslc3z8xrl0z3fv5wx2mqv5f-epoxy-1.5.2-dev
checking for references to /build in /nix/store/n3clykdhfslc3z8xrl0z3fv5wx2mqv5f-epoxy-1.5.2-dev...
/nix/store/xxspisgf3nv1pz04zzw3myz7sxb10qqg-epoxy-1.5.2
```
