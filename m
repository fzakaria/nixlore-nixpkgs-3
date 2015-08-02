From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-modules: Fix copy of go modules src
Date: Sun, 02 Aug 2015 04:17:35 +0000
Message-ID: <9086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9086
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes an error with copying sources during installPhase if src of go module conatins file with spaces.  
PR is same as #9085 but agains staging

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9086
base-commit: 1dab05033fc5b9df94b49b7c6dfb92bdd0095db9
