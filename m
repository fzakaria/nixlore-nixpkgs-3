From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Don't fail if env-vars cannot be written to
Date: Tue, 06 Oct 2015 18:33:09 +0000
Message-ID: <10262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10262
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

env-vars is a debugging aid, see
https://github.com/NixOS/nix/commit/3e5dbb24337d8416cfe46484eb2692811546a9c1
for a rationale for this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10262
base-commit: 3ea8b080045f7b3ab72e7c7f7755eaa6b273652f
