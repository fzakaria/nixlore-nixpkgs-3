From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 02:05:52 +0000
Message-ID: <43647.c405435978@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405435978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=659e3fdd-864b-4470-b5c4-3615f8cdf88b)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1
shrinking /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1/bin/busybox
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1/bin  /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1/sbin 
patching script interpreter paths in /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1
checking for references to /tmp/nix-build-busybox-1.29.1.drv-0 in /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1...
moving /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1/sbin/* to /nix/store/8g9yyiq4h2gc167p4djfb1s12dq8xfpz-busybox-1.29.1/bin
```
