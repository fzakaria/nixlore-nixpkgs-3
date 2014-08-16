From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mark ghc-heap-view/ghc-vis as broken on 7.8.3
Date: Sat, 16 Aug 2014 03:28:18 +0000
Message-ID: <3622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3622
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mark -vis broken because it depends on now-broken heap-view but I'm unsure if that's the way to proceed. If we don't do that however then we get evaluation errors about dependending on broken package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3622
base-commit: 751ccf956016a0eec21f7f6eb5b7bbb73ffc54b6
