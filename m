From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-embed needs git as dependency
Date: Fri, 08 Jan 2016 08:06:35 +0000
Message-ID: <12229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12229
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hackage.haskell.org/package/git-embed. Using functions from this package can call some template haskell which generates calls to `git` at compile time. Unfortunately unless git is already in the environment this will fail, so pure builds fail unless git is explicitly passed as a dependency. Is there an easy fix for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12229
