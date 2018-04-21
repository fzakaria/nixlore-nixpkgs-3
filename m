From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Sat, 21 Apr 2018 11:56:54 +0000
Message-ID: <37668.c383289500@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-383289500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=950692f2-3003-46f6-b71f-c50a29d4a4e5)

Attempted: ffmpeg

Partial log (click to expand)
```
building of '/nix/store/iijn12arvg57axkymh2ha6727w56h8gd-llvm-6.0.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/yvck1h5cr5qfngykd1lhypk7vl8a11y2-mesa-noglu-17.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x4mni635wqb71s2916d372j7qkcqm53b-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/klllsyfmcrdjz22i9ly6badi9r5kf7hn-SDL2-2.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6y2dlvc00ydw2fq94glvm461c53gc36f-cairo-1.15.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a25f3mm7hyw4imlz07yskpla07blj6nh-libva-2.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/30yijibghg914rrh0l1sxq19kgsj9bd1-harfbuzz-1.7.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5b8msik022biixphghm70pbwixh1nj3v-libass-0.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4xd350p6n3gvwkhs624gjyh327y6c8c0-ffmpeg-3.4.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4xd350p6n3gvwkhs624gjyh327y6c8c0-ffmpeg-3.4.2.drv' failed
```
