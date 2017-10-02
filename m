From: "luancarvalhomartins" <luancarvalhomartins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pymol missing Pwm
Date: Mon, 02 Oct 2017 18:37:12 +0000
Message-ID: <30027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30027
X-GitHub-Login: luancarvalhomartins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Pymol fails to properly load due to missing Pwm python module.

### Steps to reproduce

Install pymol, try to run it.

## Technical details

* System: 17.03.1890.41c9543f84 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1890.41c9543f84"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30027
