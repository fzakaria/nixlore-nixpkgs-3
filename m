From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smartgithg: 7.0.0 -> 7.0.2
Date: Thu, 24 Sep 2015 02:49:22 +0000
Message-ID: <10030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10030
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adapted package's freedesktop item install
script so that it works in the context of nix.
(i.e.: icons and `*.desktop` file now properly
installed by the package).

Tests:
-  Launched the application and worked with it for a while.
-  Uses the `*.desktop` as a panel shortcut successfully. Icon
  is properly displayed.
-  Rebuilt successfully after rebase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10030
base-commit: 7c149b86c3c2e84a07c7eb575e23c64878507fc8
