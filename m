From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg-sys-opengl broken (upstream-master)
Date: Wed, 13 Apr 2016 21:38:59 +0000
Message-ID: <14669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14669
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xorg-sys-opengl on latest master (76281d5) is broken. 
### Steps to reproduce

`nix-env -f . -i xorg-sys-opengl`

`replacing old ‘xorg-sys-opengl-3’
installing ‘xorg-sys-opengl-3’
these derivations will be built:
  /nix/store/6wdah4y9b5pwdk9gdrj7rzghrpa1szyi-xorg-sys-opengl-3.drv
building path(s) ‘/nix/store/x5771m047ilbv0i60zxpl3xbggks754r-xorg-sys-opengl-3’
ln: failed to create symbolic link './lib': File exists
builder for ‘/nix/store/6wdah4y9b5pwdk9gdrj7rzghrpa1szyi-xorg-sys-opengl-3.drv’ failed with exit code 1
error: build of ‘/nix/store/6wdah4y9b5pwdk9gdrj7rzghrpa1szyi-xorg-sys-opengl-3.drv’ failed`
## Technical details
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre79453.32b7b00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14669
