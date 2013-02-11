From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC: Optional dependency on llvm?
Date: Mon, 11 Feb 2013 23:37:52 +0000
Message-ID: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the ghc packages just use llvm from the PATH when passed -fllvm. Wouldn't it be purer to make it an optional dependency instead?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312
