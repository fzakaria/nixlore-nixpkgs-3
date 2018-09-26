From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.3 -> 3.0.4
Date: Wed, 26 Sep 2018 20:24:47 +0000
Message-ID: <47406.c424857355@nixpkgs.nixlore.dev>
In-Reply-To: <47406@nixpkgs.nixlore.dev>
References: <47406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47406#issuecomment-424857355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47406&attempt_id=c324d278-e2e3-4ecb-ad34-b4fcd48bfa00)

Attempted: vlc

Partial log (click to expand)
```
g++: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:32: Media.o] Error 1
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:33: all] Error 2
builder for '/nix/store/h418wwalkqzw97jd3rsfqzv27c38z8fl-live555-2018.02.28.drv' failed with exit code 2
copying path '/nix/store/a7zf6hzv4am9dar25mxsy71196ir6wsp-samba-4.7.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1ipr93n66mkp666khnnkfc5kmxh6y2dy-ffmpeg-3.4.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ii63767j4m2mszmp0bl6k1v3p51rc8hd-ffmpeg-3.4.4-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/pmlyvyry85cvlvsbhsmzd824hdk0bx0x-vlc-3.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pmlyvyry85cvlvsbhsmzd824hdk0bx0x-vlc-3.0.4.drv' failed
```
