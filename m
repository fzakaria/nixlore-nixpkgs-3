From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] im-engines: use recurseIntoAttrs
Date: Sun, 20 Mar 2016 06:01:44 +0000
Message-ID: <14070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14070
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`ibus-engines`](http://hydra.nixos.org/search?query=ibus-engines) and [`fcitx-engines`](http://hydra.nixos.org/search?query=fcitx-engines) are currently not built on Hydra.

This change should fix this, but I am not really sure that this is a correct use of `recurseIntoAttrs`.

Could someone with better Hydra and `recurseIntoAttrs` understanding review this and confirm that will work as intended?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14070
base-commit: e3aa3c6abb7109c494431f3a06d46e66d08f9bd3
