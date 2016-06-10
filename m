From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cleanSource: filter out also nix result symlinks
Date: Fri, 10 Jun 2016 12:30:20 +0000
Message-ID: <16120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16120
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convenient for multiple `nix-build` invocations during development of software using `default.nix`.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16120
base-commit: ceaf0185bd5a0c9bdf520b85e14cee38213d580b
