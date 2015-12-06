From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I think fetchgit is broken
Date: Sun, 06 Dec 2015 03:37:15 +0000
Message-ID: <11496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11496
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit https://github.com/NixOS/nixpkgs/commit/2cf7069b7da368326b51520536ac0f1020157f7a seems to have broken my calls to `fetchgit`:

Bash complains that it cannot execute the binary file. I noticed this when building `gitAndTools.hub` against nixpkgs 84b3af19b826cbab1cff4b26c0c53ee1d6e83ea3. Removing @peti's change makes it work again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11496
