From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix boost 1.55 on clang (1.56 onwards already have the fix)
Date: Mon, 09 Feb 2015 03:20:38 +0000
Message-ID: <6255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6255
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More of the pure-darwin changes. I'm not sure if this rebuilds the world. I _think_ the patches are innocuous for gcc, but if necessary I can guard them.

See https://trac.macports.org/ticket/42282 for more.

cc @shlevy (who might be able to make me a hydra jobset for this) @joelteon (who originally wrote this)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6255
base-commit: c165f24208d770713934c0cd943255d54a73d35c
