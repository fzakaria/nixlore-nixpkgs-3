From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Don't fail if env-vars cannot be written to
Date: Wed, 04 Nov 2015 15:36:45 +0000
Message-ID: <10824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10824
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

env-vars is a debugging aid, see
https://github.com/NixOS/nix/commit/3e5dbb24337d8416cfe46484eb2692811546a9c1
for a rationale for this change.

Staging version of #10262

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10824
base-commit: 3e44182487af5696d55912c701a576fa47d006b8
