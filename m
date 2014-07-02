From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add inferno, a distributed cross-platform hosted OS
Date: Wed, 02 Jul 2014 02:01:19 +0000
Message-ID: <3155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3155
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Inferno OS](http://inferno-os.org/). An `inferno` command is added to start inferno with a copy of Inferno's runtime setup correctly for the user in `$XDG_DATA_HOME/inferno`. The command line shell can be used or the windowing runtime executed with `wm/wm wm/login -u username`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3155
base-commit: f666bf4ddf3f5f50cad6e17907dae53d545444d0
