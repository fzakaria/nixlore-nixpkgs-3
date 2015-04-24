From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: update revision
Date: Fri, 24 Apr 2015 10:57:03 +0000
Message-ID: <7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7536
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ghcjs in nixpkgs depends on lens < 4.9
- current lens in nixpkgs is 4.9.1 (updated per cb01f210 to 4.9, bfe4b073 to 4.9.1)
- actual upstream ghcjs depends on lens < 4.10 (ghcjs/ghcjs@64c3768186d)
- hydra triggers the same exception: http://hydra.nixos.org/build/21569258/log/raw

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7536
base-commit: 97bcc831f1301a3a2bc811dd70f0e971b2765f79
