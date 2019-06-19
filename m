From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.tracker-miners: enable auto_features
Date: Wed, 19 Jun 2019 01:10:55 +0000
Message-ID: <63491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When tracker-miners switched from booleans to features, we were no longer building majority of the miners, since we disable auto_features by default.

cc @worldofpeace

- [x] built in sandbox on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63491
base-commit: a5e5377202e9131ec79149b6cd0757e4abcfb3c2
