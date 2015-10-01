From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: shared libs must be enabled for new ghcs
Date: Thu, 01 Oct 2015 19:35:26 +0000
Message-ID: <10170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10170
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in the comments, newer GHCs require that shared libraries are available for TH to work. Not enabling shared libraries leads to errors where GHC complains about missing shared libraries. This only adds an assertion, so it doesn't cause any rebuilts. 

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10170
base-commit: 14961c87810330d22fc1ee11e11a17e32805ff8b
