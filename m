From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ultrastar-creator/ultrastar-manager: wrapQtAppsHook
Date: Mon, 07 Oct 2019 22:23:09 +0000
Message-ID: <70673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70673
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was impossible to start them from a nix shell because they were not
wrapped.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70673
base-commit: 90c89eac6e78fef62e86b88f8d8d4b4a70cccf49
