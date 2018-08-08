From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docrep: init at 0.2.3
Date: Wed, 08 Aug 2018 08:32:38 +0000
Message-ID: <44665.c411330031@nixpkgs.nixlore.dev>
In-Reply-To: <44665@nixpkgs.nixlore.dev>
References: <44665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44665#issuecomment-411330031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44665&attempt_id=9820ff5c-c2e8-42e1-ab74-09ef9b0e7122)

Attempted: python3.pkgs.docrep

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.docrepp

Partial log (click to expand)
```
Installing collected packages: docrep
Successfully installed docrep-0.2.3
/build/docrep-0.2.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxysam5fy2f633d3f17hz8f0gzqnbcc2-python3.6-docrep-0.2.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxysam5fy2f633d3f17hz8f0gzqnbcc2-python3.6-docrep-0.2.3/lib
patching script interpreter paths in /nix/store/nxysam5fy2f633d3f17hz8f0gzqnbcc2-python3.6-docrep-0.2.3
checking for references to /build in /nix/store/nxysam5fy2f633d3f17hz8f0gzqnbcc2-python3.6-docrep-0.2.3...
/nix/store/nxysam5fy2f633d3f17hz8f0gzqnbcc2-python3.6-docrep-0.2.3
```
