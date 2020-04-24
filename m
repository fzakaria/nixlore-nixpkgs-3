From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ibus: fix dconf db installation"
Date: Fri, 24 Apr 2020 22:23:13 +0000
Message-ID: <85970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85970
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#85892

Eval issue
```
error: The option `environment.etc.dconf.source' is used but not defined.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85970
base-commit: eeb4e522b5d25408faab02c79a34ead8228531c9
