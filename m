From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin gnuplot: configure --without-x
Date: Sun, 03 Nov 2013 17:45:39 +0000
Message-ID: <1166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1166
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the native aqua driver on Mac, and avoid depending on X11-related
libs.

Also do not depend on Emacs. It's not clear to me why Emacs is needed
to build gnuplot, and including it seems to make us pull in gtk+

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1166
base-commit: 795753bbc6ceece3fabcdcaca24010f62538b77c
