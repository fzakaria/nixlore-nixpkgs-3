From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Django 1.8 is EOL
Date: Sat, 22 Dec 2018 14:20:32 +0000
Message-ID: <52679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52679
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Django version 1.8 has reached EOL in april 1, 2018 https://www.djangoproject.com/download/

modules affected:
+ graphite
https://github.com/nixos/nixpkgs/blob/d60f6d2d5d2c6f4774a4558221da6ba93bb37956/nixos/modules/services/monitoring/graphite.nix#L463-L468
graphite-web already supports django_2_0 https://github.com/graphite-project/graphite-web/pull/2278

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52679
