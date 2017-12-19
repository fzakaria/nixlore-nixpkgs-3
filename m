From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.1 -> 2.2.3
Date: Tue, 19 Dec 2017 20:08:08 +0000
Message-ID: <32801.r84575370@nixpkgs.nixlore.dev>
In-Reply-To: <32801@nixpkgs.nixlore.dev>
References: <32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32801#pullrequestreview-84575370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
checking for references to /tmp/nix-build-libvdpau-1.1.1.drv-0 in /nix/store/nbznv2wgpb3cww4bfn9r71414s5j4wn6-libvdpau-1.1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/0nzgrdkfmvlq7pl5bjzr2qhyl8lm4y83-libvdpau-1.1.1-dev
stripping (with flags -S) in /nix/store/0nzgrdkfmvlq7pl5bjzr2qhyl8lm4y83-libvdpau-1.1.1-dev/lib 
patching script interpreter paths in /nix/store/0nzgrdkfmvlq7pl5bjzr2qhyl8lm4y83-libvdpau-1.1.1-dev
checking for references to /tmp/nix-build-libvdpau-1.1.1.drv-0 in /nix/store/0nzgrdkfmvlq7pl5bjzr2qhyl8lm4y83-libvdpau-1.1.1-dev...
cannot build derivation ‘/nix/store/kf14qdwjykzlpzh177j4jfxgkak2l0iy-mesa-noglu-17.2.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yv3ffhwcskgjpfnlqbw1aravd6c889q1-cairo-1.14.10.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/swkx3gkysf1x9cl4yph8mm2iwl85gni5-poppler-glib-0.56.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/skyjsw8ax4fc1kgx04qss9rgyrikwi95-gdal-2.2.3.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/skyjsw8ax4fc1kgx04qss9rgyrikwi95-gdal-2.2.3.drv’ failed
```
