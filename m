From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: 2019.10.20 -> 2019.11.22
Date: Mon, 02 Dec 2019 17:49:05 +0000
Message-ID: <74452.r325418960@nixpkgs.nixlore.dev>
In-Reply-To: <74452@nixpkgs.nixlore.dev>
References: <74452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74452#pullrequestreview-325418960
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 74452` [1](https://github.com/Mic92/nix-review)

  2 package are marked as broken and were skipped:
- libsForQt511.phonon-backend-vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - libsForQt511.vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)

  1 package failed to build:
- obs-ndi (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)

  15 package were build:
- cantata (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - elisa (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - libsForQt5.phonon-backend-vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - live555 (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - megaglest (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - minitube (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - obs-linuxbrowser (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - obs-studio (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - obs-wlrobs (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - pympress (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - python27Packages.python-vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - python37Packages.python-vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - python38Packages.python-vlc (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)
  - strawberry (libsForQt512.phonon-backend-vlc ,libsForQt512.vlc ,libsForQt5.vlc ,vlc_qt5)

---

`obs-ndi` failed only because I did not manually prefetch the NDI SDK into my nix store

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
