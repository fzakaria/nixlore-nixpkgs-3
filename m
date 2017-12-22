From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adapt haskell builder to new Setup register behavior with internal libraries
Date: Fri, 22 Dec 2017 15:03:48 +0000
Message-ID: <32980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32980
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://www.haskell.org/cabal/users-guide/installing-packages.html#cmdoption-setup-register-gen-pkg-config:

> This option outputs a directory if the package requires multiple registrations: this can occur if internal/convenience libraries are used. These configuration file names are sorted so that they can be registered in order.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32980
