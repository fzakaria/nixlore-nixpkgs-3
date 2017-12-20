From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of poppler_qt4
Date: Wed, 20 Dec 2017 05:52:02 +0000
Message-ID: <32883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently released [poppler 0.62](https://poppler.freedesktop.org/releases.html) removes the QT4 support.

For now, we will split the package and keep `popper_qt4` on 0.61.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32883
