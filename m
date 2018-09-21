From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.173 -> 0.174
Date: Fri, 21 Sep 2018 00:06:31 +0000
Message-ID: <47081.c423372969@nixpkgs.nixlore.dev>
In-Reply-To: <47081@nixpkgs.nixlore.dev>
References: <47081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47081#issuecomment-423372969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47081&attempt_id=782b34de-c057-443e-a6b9-48870fcf1a37)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/lib/elfutils/libebl_riscv-0.174.so
shrinking /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/lib/elfutils/libebl_ppc-0.174.so
shrinking /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/lib/elfutils/libebl_arm-0.174.so
shrinking /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/lib/elfutils/libebl_m68k-0.174.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/lib  /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/bin
patching script interpreter paths in /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174
/nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174...
/nix/store/2jlin5n5ydzkl30h0spmi8jv9i0nxsh6-elfutils-0.174
```
