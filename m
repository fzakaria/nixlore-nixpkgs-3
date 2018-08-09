From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.07.10 -> 2018.08.04
Date: Thu, 09 Aug 2018 15:19:32 +0000
Message-ID: <44817.c411795221@nixpkgs.nixlore.dev>
In-Reply-To: <44817@nixpkgs.nixlore.dev>
References: <44817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44817#issuecomment-411795221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44817&attempt_id=474548f1-2966-4b80-bef3-47f37dff4b9b)

Attempted: python2.pkgs.youtube-dl, python3.pkgs.youtube-dl

Partial log (click to expand)
```
STRIP   libavcodec/x86/vp9itxfm.o
skipping strip -x libavcodec/x86/vp9itxfm.o
X86ASM  libavcodec/x86/vp9itxfm_16bpp.o
STRIP   libavcodec/x86/vp9itxfm_16bpp.o
skipping strip -x libavcodec/x86/vp9itxfm_16bpp.o
X86ASM  libavcodec/x86/vp9lpf.o
building of '/nix/store/l3d5iga6p4i66wxjdh3hrh682q7kk2vr-ffmpeg-3.4.4.drv' timed out after 1200 seconds
cannot build derivation '/nix/store/z49k3px152sdcsm8wi0ij7cch50gdm4z-python2.7-youtube-dl-2018.08.04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q7vdgqf8ms5i9pinf76602rfr0p2cwxm-python3.6-youtube-dl-2018.08.04.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q7vdgqf8ms5i9pinf76602rfr0p2cwxm-python3.6-youtube-dl-2018.08.04.drv', '/nix/store/z49k3px152sdcsm8wi0ij7cch50gdm4z-python2.7-youtube-dl-2018.08.04.drv' failed
```
