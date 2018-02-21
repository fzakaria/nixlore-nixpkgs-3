From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva, libva-utils and vaapiIntel: 2.0.0 -> 2.1.0 (VA-API: 1.0.0 -> 1.1.0)
Date: Wed, 21 Feb 2018 03:46:43 +0000
Message-ID: <35259.c367204733@nixpkgs.nixlore.dev>
In-Reply-To: <35259@nixpkgs.nixlore.dev>
References: <35259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35259#issuecomment-367204733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35259&attempt_id=1776b883-697c-4959-9964-4dc6bad8a662)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sbgly6172y90bgkh13k3psgljf2p0rln-libva-2.1.0-dev
checking for references to /tmp/nix-build-libva-2.1.0.drv-0 in /nix/store/sbgly6172y90bgkh13k3psgljf2p0rln-libva-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0
shrinking /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0/lib/libva.so.2.100.0
shrinking /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0/lib/libva-drm.so.2.100.0
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0/lib 
patching script interpreter paths in /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0
checking for references to /tmp/nix-build-libva-2.1.0.drv-0 in /nix/store/a7hlg5b716kb1jka0d581jfpfqrfm0kb-libva-2.1.0...
/nix/store/sbgly6172y90bgkh13k3psgljf2p0rln-libva-2.1.0-dev
```
