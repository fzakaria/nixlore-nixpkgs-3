From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell generic builder: enable parallel builds for GHC 8.0.2
Date: Fri, 16 Dec 2016 20:21:19 +0000
Message-ID: <21214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21214
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://ghc.haskell.org/trac/ghc/ticket/4012, this should/could work again. I think it's worthwhile enabling it and if errors appear, we report to upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21214
base-commit: 086e5d09a1f364b427ed27817c44dd563180eb28
