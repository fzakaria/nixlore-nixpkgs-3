From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gn: use python2 as gn is incompatible with python3
Date: Thu, 17 Jan 2019 23:47:35 +0000
Message-ID: <54225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54225
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't trigger a rebuild on NixOS x86_64. Without this, `gn` fails when built with `python` pointing to `python3`.

cc @stesie @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54225
base-commit: 5e691849ead8fc2e2cd06926942ad123ad565b9d
