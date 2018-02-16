From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idsk : init at unstable-2018-02-11
Date: Fri, 16 Feb 2018 16:26:46 +0000
Message-ID: <35045.c366284579@nixpkgs.nixlore.dev>
In-Reply-To: <35045@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045#issuecomment-366284579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35045&attempt_id=8cc9ac05-43b4-4a36-a322-978452e6a7e4)

Partial log (click to expand)
```
[100%] Built target iDSK
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729
shrinking /nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729/bin/iDSK
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729/bin
patching script interpreter paths in /nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729
checking for references to /build in /nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729...
/nix/store/m2kxyc5jbd0vxffy2gmbxnhxnfg02007-idsk-0.16-1846729
```
