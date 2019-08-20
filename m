From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libv4l: disable building qt
Date: Tue, 20 Aug 2019 22:23:19 +0000
Message-ID: <67132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fda2590abb81 ported v4l-utils to Qt5. Unfortunately, they included it into libv4l variant, increasing the closure size for sane-backends among other things. This removes the GUI support from the library.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67132
base-commit: c5c47203dcc63aa49235b0f73124917cd94f1f31
