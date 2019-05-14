From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.16.5 -> 1.16.6
Date: Tue, 14 May 2019 09:16:12 +0000
Message-ID: <61447.r237120483@nixpkgs.nixlore.dev>
In-Reply-To: <61447@nixpkgs.nixlore.dev>
References: <61447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61447#pullrequestreview-237120483
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested some reverse-deps. vlc and v4l binaries works.

---
Result of `nix-review pr 61447` [1](https://github.com/Mic92/nix-review)

  11 package were build:
- libv4l (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - pipewire (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - ptlib (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - qsstv (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - qstopmotion (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - unicap (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - utox (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - v4l_utils (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - vlc (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - xineLib (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)
  - zbar (digikam5 ,libreoffice-still ,kdeApplications.libksane ,pidgin-with-plugins ,pidgin-latex ,pidginlatexSF ,pidgin-msn-pecan ,pidgin-osd ,pidgin-otr ,pidgin-sipe ,pidgin-window-merge ,sane-backends ,sane-backends-git ,sane-frontends ,skypeforlinux ,telepathy_farstream ,telepathy_haze ,telepathy_qt ,libsForQt5.telepathy ,virt-viewer ,wineFull ,winePackages.stable ,winePackages.base ,wine-staging ,winePackages.unstable ,wineWowPackages.stable)

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
