From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstl: init at 0.9.3
Date: Thu, 19 Apr 2018 16:58:53 +0000
Message-ID: <38970.c382808110@nixpkgs.nixlore.dev>
In-Reply-To: <38970@nixpkgs.nixlore.dev>
References: <38970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38970#issuecomment-382808110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38970&attempt_id=ad790f3b-8841-4402-8fce-c8282555c3e4)

Attempted: fstl

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3
shrinking /nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3/bin/fstl
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3/bin
patching script interpreter paths in /nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3
checking for references to /build in /nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3...
postPatchMkspecs
/nix/store/ccm0pvkgdgda5lngvs2lfxxd8wc6c6mi-fstl-0.9.3
```
