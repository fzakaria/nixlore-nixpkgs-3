From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt-gstreamer{,1}: drop
Date: Thu, 19 Sep 2019 02:36:16 +0000
Message-ID: <69070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69070
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
(Progresses Qt4 cleanup #33248, gstreamer cleanup #39975)

This was a GNOME-related projects to provide `gst` bindings to Qt folks, both legacy and latest officially stated as unmaintained.
Both has no dependencies.

It is derived from my https://github.com/NixOS/nixpkgs/issues/33248#issuecomment-532935353

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69070
base-commit: 6ff8b675e0c2730e54f95d232a93e5b01813f389
