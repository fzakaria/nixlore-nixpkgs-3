From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-splot: unbreak by using Chart 0.17 instead of 1.0
Date: Fri, 06 Sep 2013 20:48:26 +0000
Message-ID: <927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/927
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring back the Chart 0.17 expression the way it was before the 1.0 bump
that broke splot.

@peti: Does it look OK? I can commit it myself (for linear history) if you ACK it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/927
base-commit: bf9b36b616e4a0901d8b5582948db10805f002a4
