From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Fri, 07 Feb 2020 05:53:13 +0000
Message-ID: <79416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [x] libportal: init at 0.3
* [x] ostree: 2019.2 → 2019.6
    * [⏳] installed tests passing (possibly stuck)
* [x] zchunk: init at 1.1.5
* [x] librepo: 1.9.2 → 1.11.2
* [x] rpm-ostree: 2019.5 → 2020.1
* [x] malcontent: init at 0.4.0
    * [x] installed tests passing
* [x] glib-testing: init at 0.1.0
    * [x] installed tests passing
* [x] flatpak: 1.4.2 → 1.6.1
    * [⏳] installed tests passing
* [x] xdg-desktop-portal: 1.4.2 → 1.6.0
    * [⏳] checkPhase seems stuck
    * [ ] installed tests passing – depends on https://github.com/flatpak/xdg-desktop-portal/pull/428. (does not apply cleanly)
* [x] xdg-desktop-portal-gtk: 1.4.0 → 1.6.0
* [x] gnome-desktop-testing: 2018.1 → unstable-2019-12-11
…

Closes: #78793

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79416
base-commit: eaeb87add1ec31b3b088b65aa601b3c4f6d78e51
