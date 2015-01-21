From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Only set NIX_ENFORCE_PURITY when NIX_IGNORE_SYMLINK_STORE is unset
Date: Wed, 21 Jan 2015 17:29:27 +0000
Message-ID: <5888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5888
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `NIX_IGNORE_SYMLINK_STORE`, one probably doesn't want to use `NIX_ENFORCE_PURITY`, because that will always fail because the symlinks get resolved. Should we avoid setting `NIX_ENFORCE_PURITY` in this case?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5888
