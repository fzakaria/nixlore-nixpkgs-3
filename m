From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rethinkdb: patch sed command on darwin
Date: Thu, 18 Jun 2015 14:46:15 +0000
Message-ID: <8386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8386
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RethinkDB fails to install on Darwin because the version of sed on Darwin expects different arguments. This patches the sed command to what the version of sed used in nix to build RethinkDB expects.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8386
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
