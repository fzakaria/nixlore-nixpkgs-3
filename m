From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsgi could use a minimum working example in the docs
Date: Sun, 25 Jun 2017 22:29:14 +0000
Message-ID: <26861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26861
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm currently trying to set up a nixos instance, which serves the `moinmoin` example provided in [`modules/services/web-servers/uwsgi.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/uwsgi.nix#L91).
I couldn't make it work however, which is why I would appreciate a minimal working example included in the nixos docs on how to properly use uwsgi with python.


## Technical details

* System: 17.03.1395.9b948ea439 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.1395.9b948ea439"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26861
