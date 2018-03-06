From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sdl2 and friends update
Date: Tue, 06 Mar 2018 19:50:10 +0000
Message-ID: <36389.c370905704@nixpkgs.nixlore.dev>
In-Reply-To: <36389@nixpkgs.nixlore.dev>
References: <36389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36389#issuecomment-370905704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36389&attempt_id=f2d710d4-8ae5-490f-8576-617cdea782f1)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3
shrinking /nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3/lib/libSDL2_image-2.0.so.0.2.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3/lib 
patching script interpreter paths in /nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3
checking for references to /tmp/nix-build-SDL2_image-2.0.3.drv-0 in /nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3...
/nix/store/kn821j0j85zncz1m4q7qwxb1wwhvaxb4-SDL2-2.0.8
/nix/store/rpr53a3mqpqbzyn1ck45d66iimc6vv6b-SDL2_gfx-1.0.4
/nix/store/0sg821l7y985j22zbpd49p13zxdyal3m-SDL2_image-2.0.3
```
