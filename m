From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Kodi: use kodi fork of libdvdnav/libdvdread. Fix #24153 (dvd playback)
Date: Sun, 02 Apr 2017 18:20:06 +0000
Message-ID: <24571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24571
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The Kodi project has forked libdvdnav and libdvdread to include kodi specific support. See http://forum.kodi.tv/printthread.php?tid=294976
Dvd playback in kodi does not work with upstream libdvdnav/libdvdread.

###### Things done

- Built on platform(s)
   - [x] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24571
base-commit: 1be61d192137ad022a9e1b8fd5d1f3d76fc5bbfc
