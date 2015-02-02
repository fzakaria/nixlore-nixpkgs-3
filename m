From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ihaskell-with-packages: add environment
Date: Mon, 02 Feb 2015 21:44:01 +0000
Message-ID: <6110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6110
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IHaskell haskellngPackages environment. Since I don't have any better ideas it was shamelessly "inspired" from @abbradar's #5025 ngwrapper.

I will also frustratingly note that this wrapper shares the same runtime problem as the non ng-one, as described in https://github.com/gibiansky/IHaskell/issues/340 (If anyone has any idea of what it could be; I would appreciate the help)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6110
base-commit: b9cc04329b19119ae0b2a410868d014f3f82cf10
