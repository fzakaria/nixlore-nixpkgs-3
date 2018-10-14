From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.94 -> 2.4.95
Date: Sun, 14 Oct 2018 14:46:13 +0000
Message-ID: <48413.c429632234@nixpkgs.nixlore.dev>
In-Reply-To: <48413@nixpkgs.nixlore.dev>
References: <48413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48413#issuecomment-429632234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48413&attempt_id=6240bb2a-d6f7-485b-8da3-cb695e023d72)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin/modetest
shrinking /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin/proptest
shrinking /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin/modeprint
shrinking /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin/kms-universal-planes
shrinking /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin/kms-steal-crtc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin/bin
patching script interpreter paths in /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin
checking for references to /build in /nix/store/awg5qg3589szniw8lcqxqgpr99rx0c1p-libdrm-2.4.95-bin...
/nix/store/l6c1j6in7iyxxvx3zibgxbmflnn7rlkr-libdrm-2.4.95
```
