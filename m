From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add xfconf runtime dependency to xfce apps
Date: Sat, 05 May 2018 05:17:42 +0000
Message-ID: <39997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39997
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xfce4-panel requires xfconf as a runtime dependency in order to actually load configs.
~~deja-dup requires dconf as a runtime dependency in order to actually save configs.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39997
base-commit: 8e18b7c409600faf9b60685944a00fb1bb4f1c3f
