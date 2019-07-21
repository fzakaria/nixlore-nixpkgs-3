From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to iterate on failed Haskell builds
Date: Sun, 21 Jul 2019 03:18:41 +0000
Message-ID: <65210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65210
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes building Haskell packages fails. `nix-build --keep-failed` allows us to keep the directory.

But then what? How do we reproduce/iterate on the issue to debug it by `cd`ing into the kept directory?

**That should be documented.**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65210
