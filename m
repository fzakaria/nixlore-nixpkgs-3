From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable haddock from hnn
Date: Tue, 29 Sep 2015 05:02:11 +0000
Message-ID: <10128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10128
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling haddock in hnn, because the inline '-- ^' is broken, this
breaks the build. By ignoring the haddock build, `hnn` builds again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10128
base-commit: 788800e437c4a0a25d95e217540bded68804b25e
