From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Clean up command-line tools a bit
Date: Sat, 04 Oct 2014 18:54:27 +0000
Message-ID: <4382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4382
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to use an impure hdiutil, for an upcoming bootstrapped stdenv for darwin!

There's still a bug in the package unpacking that leads to broken symlinks for framework headers. I'll fix that shortly, but this is valuable independently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4382
base-commit: 71806b7cba1e03fefd2c883791bc7f7857643fa4
