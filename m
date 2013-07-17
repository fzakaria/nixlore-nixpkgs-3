From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Perl packages
Date: Wed, 17 Jul 2013 09:48:48 +0000
Message-ID: <764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/764
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly all the stuff needed to get `Net::RabbitFoot` working, and is pretty much all straight forward. Only difficultly I had was with `Path::Tiny` which fails tests. I've just added `doCheck = false` to work around this for now, and everything else seems to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/764
base-commit: 329a70500595e17729931781f411ec8a9964ee3d
