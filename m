From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: decrease mkOptionDefault priority to 1500
Date: Sun, 17 Jun 2018 20:30:19 +0000
Message-ID: <42138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42138
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That allows to create defaults between `mkDefault` and `mkOptionDefault`. That would be very useful for `nixos-hardware` repo where ideally we should use level of priority lower than `mkDefault`, so that `mkDefault` works if set by user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42138
base-commit: 176380dbbbbf53434c0833f0120fff52c9e0902c
