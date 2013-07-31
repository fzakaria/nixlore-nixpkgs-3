From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fixed patch rejection and added RPATH magic
Date: Wed, 31 Jul 2013 19:44:24 +0000
Message-ID: <797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/797
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please someone review this. why is:
   SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
needed?

if this RPATH magic wasn't added it would then result in dynamic linking errors for smokegen which would render it useless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/797
base-commit: 91bb940160427792d4515391c55fde2b4c108cb0
