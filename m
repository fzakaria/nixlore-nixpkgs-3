From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Recode: Build on OS X
Date: Fri, 16 May 2014 21:40:18 +0000
Message-ID: <2671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2671
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, this needs a forced LDFLAGS, presumably because of an oversight upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2671
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
