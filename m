From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add dependencies of repology
Date: Sat, 26 May 2018 21:55:50 +0000
Message-ID: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to run Repology so I can potentially modify it help with https://github.com/NixOS/nixpkgs/issues/41029

###### Things done

- [x] built all these on NixOS
- [x] ran Repology's `python repology-update.py -f -u  -p nix` in a nix-shell using these dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41118
base-commit: d90eea8cff60490249a614813a76ddd8afa517f8
