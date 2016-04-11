From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update gup and rename gfxmonk -> timbertson
Date: Mon, 11 Apr 2016 15:05:49 +0000
Message-ID: <14600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14600
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from `fetchgit` to `fetchFromGitHub`, since all gup releases seem to be properly (and consistently) tagged and it removes the need to match hashes to version numbers.

@timbertson: what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14600
base-commit: 62baa5df29966ef39fe1cc445a86d1b5f85c46a5
