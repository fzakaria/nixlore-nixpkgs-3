From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proggyfonts: fix output hash
Date: Mon, 04 Sep 2017 04:14:38 +0000
Message-ID: <28960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28960
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this derivation was broken by
c6e200ea7c8eb71463d239285236e2a429fd06cd

cc @volth

Fixes proggyfonts failure in #28643

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28960
base-commit: ebce795c5c6d5d156783cff389194ab6e6c7eba5
