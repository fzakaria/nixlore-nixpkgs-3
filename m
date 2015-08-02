From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-modules: Fix copy of go modules src
Date: Sun, 02 Aug 2015 03:37:59 +0000
Message-ID: <9085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9085
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes an error with copying sources during installPhase if src of go module conatins file with spaces

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9085
base-commit: da76816b0ccf503ab36e9e2b541315d296e5191b
