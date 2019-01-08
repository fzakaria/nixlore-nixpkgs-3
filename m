From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.buildStackProject: use setup hook
Date: Tue, 08 Jan 2019 03:30:58 +0000
Message-ID: <53618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53618
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes things easier and hopefully fixes the arg too long issue.

Fixes #49206.

Also reworks a few things in generic-stack-builder.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53618
base-commit: e39ff06b16324025ecfe50e70b890e2286ff4338
