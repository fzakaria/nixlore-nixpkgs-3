From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libva{,-utils}: 2.1.0 -> 2.3.0, bump vaapiIntel to 2.2.0 since no 2.3.0
Date: Tue, 30 Oct 2018 23:03:09 +0000
Message-ID: <49493.c434501645@nixpkgs.nixlore.dev>
In-Reply-To: <49493@nixpkgs.nixlore.dev>
References: <49493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49493#issuecomment-434501645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49493&attempt_id=e8b94a32-a311-4c7a-8699-acd929ace3ff)

Attempted: intel-gpu-tools, libva, libva-utils, vaapiIntel

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6wchqpfx97zg83ms7c3ijzd879lfvvvd-intel-vaapi-driver-2.2.0
shrinking /nix/store/6wchqpfx97zg83ms7c3ijzd879lfvvvd-intel-vaapi-driver-2.2.0/lib/dri/i965_drv_video.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wchqpfx97zg83ms7c3ijzd879lfvvvd-intel-vaapi-driver-2.2.0/lib
patching script interpreter paths in /nix/store/6wchqpfx97zg83ms7c3ijzd879lfvvvd-intel-vaapi-driver-2.2.0
checking for references to /build in /nix/store/6wchqpfx97zg83ms7c3ijzd879lfvvvd-intel-vaapi-driver-2.2.0...
```
