From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aescrypt: use https to fetch archive
Date: Sun, 13 Aug 2017 12:21:45 +0000
Message-ID: <28233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28233
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Use HTTPS instead of HTTP where available.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

cc @lovek323  @qknight

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28233
base-commit: 48541d463bb8180de10d705da7ac0d0f5c1d632d
