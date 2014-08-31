From: "vlstill" <vlstill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Enable dmeventd"
Date: Sun, 31 Aug 2014 21:11:16 +0000
Message-ID: <3914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3914
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit eecfa6d657380ec52d34017da0fde37332a182a8.
It breaks build of extra utils:
https://github.com/NixOS/nixpkgs/issues/3913

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3914
base-commit: 622bdca26c55872ef8870ff3316360fade96f056
