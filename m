From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinc: add Restart in systemd serviceConfig
Date: Wed, 27 Jul 2016 08:46:59 +0000
Message-ID: <17295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17295
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We had some tinc segfaults. This change is intended to automatically restart them on-failure in order to reduce downtimes.
###### Things done
- [x] Tested on several hosts

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17295
base-commit: e412f2199a8e31d22c0ffa178c29c97c8e308983
