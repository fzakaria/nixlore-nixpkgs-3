From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyqt5: 5.4.2 -> 5.5.1
Date: Thu, 07 Jan 2016 18:20:40 +0000
Message-ID: <12213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12213
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an annoying bug in qutebrowser: [displaying large diffs in github is really slow with Qt 5.4, but that is fixed in Qt 5.5](https://github.com/The-Compiler/qutebrowser/issues/1179#issuecomment-163569447). 

I have tested the upgrade with both packages that depend on pyqt5: qutebrowser and calibre.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12213
base-commit: 99a08b3b4f96d3720f46b11fc49d9079596e1e09
