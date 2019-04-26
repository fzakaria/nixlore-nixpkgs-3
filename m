From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Fri, 26 Apr 2019 10:20:20 +0000
Message-ID: <55886.c487008090@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-487008090
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all 

 nixos-version 
19.03.172361.cf3e277dd0b (Koi)

I have the same collision on kill gnutar resolvconf
but also on 

collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png'
collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png'
collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png'
collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png'
collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz'
collision between `/nix/store/iv79hkw8fh1mdhin7f78vwdi3396y3iy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz'
collision between `/nix/store/g65w9fpc5b3xgl15s2xvigv0d0z6487p-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png' and `/nix/store/mrfyscriilpbyqvnfpgwa87ly4hky3jr-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png'
