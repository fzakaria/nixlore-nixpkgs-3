From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Turn some license strings into lib.licenses values
Date: Thu, 19 Jun 2014 04:23:52 +0000
Message-ID: <3008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3008
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Covers the easy-to-convert things where we could guess at what the lib.licenses value should be.

It would probably be clever to first push onto separate branch for Hydra to build to see whether this doesn't break anything.

See #2999 and #739 for discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3008
base-commit: 3447b018c23e2e7cc3f9decb3e9cfde4228c2b46
