From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.6.0 -> 6.8.0
Date: Sat, 19 May 2018 15:12:56 +0000
Message-ID: <40653.c390411504@nixpkgs.nixlore.dev>
In-Reply-To: <40653@nixpkgs.nixlore.dev>
References: <40653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40653#issuecomment-390411504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40653&attempt_id=b8481c08-5d1d-4e20-a241-8ebbf35fceb4)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06
shrinking /nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06/bin/.shotcut-wrapped
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06/bin
patching script interpreter paths in /nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06
checking for references to /build in /nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06...
postPatchMkspecs
postPatchMkspecs
/nix/store/hi36akgc1a2j2nfqyigzmn8zlh8vpfcz-shotcut-18.03.06
```
