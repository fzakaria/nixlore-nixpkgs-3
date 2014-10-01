From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Higan: adding config.higan.{guiToolkit,profile} options
Date: Wed, 01 Oct 2014 00:34:16 +0000
Message-ID: <4340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4340
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can parametrize Higan locally.
By default, guiToolkit = "gtk" and profile = "performance" (the accuracy
profile is seriously slow on my machine :) )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4340
base-commit: 0e9cf136af70220768af6f252d0e8151e312b714
