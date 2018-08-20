From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add some substitutions for the ip calls in ManagedRoutes. Fixes #45022
Date: Mon, 20 Aug 2018 16:01:00 +0000
Message-ID: <45391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45391
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #45022 Superceeds #45383

###### Motivation for this change

Manged routes aren't being created

###### Things done

Pulled in and fixed a change from @zimbatm in #45383 and also caught another instance. I've tested this in a nixos module pointing at a zerotier network with a managed route that wasn't visible in the routing table before this change and now is.

 ---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45391
base-commit: f8f6ab3e8293e823954490a0e9d48e3933c1e326
