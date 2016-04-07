From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] WIP: plasma 5.5 -> 5.6 + wayland support
Date: Thu, 07 Apr 2016 15:28:04 +0000
Message-ID: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always wanted to try out kde wayland. So here it is.

What works so far. On terminal run:

dbus-launch --exit-with-session startplasmacompositor

What doesn't work yet nested sessions in X and sddm. Though sddm is probably just a question of adding the appropriate module. It doesn't really make sense to call it `services.x11.desktop-managers....` though.

Any advice on how to continue is welcome.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14517
base-commit: c245d1478e7e9c72b159816ad35684b28101477f
