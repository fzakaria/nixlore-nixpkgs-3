From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Fri, 20 Mar 2020 12:39:07 +0000
Message-ID: <82993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the same script as #78265.
Additionally, manually replaced `http://goodies.xfce.org`
with https.

@ryantm: Maybe we could integrate this behaviour in @r-ryantm?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82993
base-commit: ecce3a7bc9a35415b82169630d352abddf6bcdd2
