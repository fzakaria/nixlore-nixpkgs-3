From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libv4l: disable building Qt
Date: Tue, 20 Aug 2019 22:52:11 +0000
Message-ID: <67134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we added wrapQTAppHooks to qt5.mkDerivation, it pollutes the closure of everything it touches even when package is not building with QT support.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67134
base-commit: c5c47203dcc63aa49235b0f73124917cd94f1f31
