From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add emacs24-nox: emacs built without X (or GTK) libraries.
Date: Wed, 14 Aug 2013 13:02:57 +0000
Message-ID: <830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/830
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also fixes an issue where pkgconfig was only added as a
dependency when gtk support was enabled. This made ./configure unable
to find other libraries (libtiff, libxml2, gnutls, and others).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/830
base-commit: 91ad63716cc6ea27598023493b542b086d3bd428
