From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shotwell: use gsettings dconf backend, use hicolor_icon_theme
Date: Mon, 22 Dec 2014 09:40:42 +0000
Message-ID: <5434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5434
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue #5433. Whilst at it, I found that shotwell also requires hicolor_icon_theme in a few of its dialog windows, so I've added it in as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5434
base-commit: 924b55c6a77bd2218c2845039b19070560bf8f77
