From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/virtualisation/gcp:_Use_lib/make-disk-image_f?= =?utf-8?q?or_building_Google=E2=80=A6?=
Date: Mon, 27 Feb 2017 09:57:11 +0000
Message-ID: <23233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23233
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… Compute images

###### Motivation for this change

Code re-use.


###### Things done

- [x] Built image file, created a Google Compute Image with it, provisioned a Google Compute VM instance using it.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23233
base-commit: 7864782d71b3653b7c50da492f5548b3cf3dc0ca
