From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnonlin: use httpS to fetch archive
Date: Thu, 17 Aug 2017 20:09:34 +0000
Message-ID: <28356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28356
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fetch archive with https instead of http.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28356
base-commit: 1ec12e2016fc1d8790330e8b5bd694d8bd910a56
