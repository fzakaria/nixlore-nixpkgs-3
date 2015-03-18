From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] VLC wants a newer version of libdvdnav
Date: Wed, 18 Mar 2015 20:40:37 +0000
Message-ID: <6886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6886
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated libdvdnav/libdvdread to latest versions
- Removed libdvdnav patches since they have been incorporated into the
  latest release
- Added `--enable-dvdnav` configure flag to VLC to ensure that if this
  happens again VLC will fail to build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6886
base-commit: 5c59b23cefe7471b638dcb628e67c76a6ba54bfa
