From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: execute the extraConfig before loading wp-settings.php
Date: Tue, 08 Sep 2015 23:18:32 +0000
Message-ID: <9733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9733
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed so that settings defined in `extraConfig` actually get handled.

I spend several hours figuring out why my `extraConfig` wasn't working so it would be great if this could be merged.

@qknight: do you think this makes sense?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9733
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
