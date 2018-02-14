From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopkgs: init at 2017-12-29
Date: Wed, 14 Feb 2018 07:47:42 +0000
Message-ID: <33430.c365522388@nixpkgs.nixlore.dev>
In-Reply-To: <33430@nixpkgs.nixlore.dev>
References: <33430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33430#issuecomment-365522388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33430&attempt_id=7d17616c-60a6-4645-b35d-ba30c7c7e063)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vj5drrvkcl01vxrqr8b0shkzzxgyjljd-gopkgs-unstable-2017-12-29-bin/bin 
patching script interpreter paths in /nix/store/vj5drrvkcl01vxrqr8b0shkzzxgyjljd-gopkgs-unstable-2017-12-29-bin
checking for references to /tmp/nix-build-gopkgs-unstable-2017-12-29.drv-0 in /nix/store/vj5drrvkcl01vxrqr8b0shkzzxgyjljd-gopkgs-unstable-2017-12-29-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/8b02pa18a8kpiv3nbwiwgrpx0sg7x84l-gopkgs-unstable-2017-12-29
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8b02pa18a8kpiv3nbwiwgrpx0sg7x84l-gopkgs-unstable-2017-12-29
checking for references to /tmp/nix-build-gopkgs-unstable-2017-12-29.drv-0 in /nix/store/8b02pa18a8kpiv3nbwiwgrpx0sg7x84l-gopkgs-unstable-2017-12-29...
/nix/store/vj5drrvkcl01vxrqr8b0shkzzxgyjljd-gopkgs-unstable-2017-12-29-bin
```
