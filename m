From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git produces different store paths from fetchgit
Date: Tue, 03 Mar 2015 21:07:16 +0000
Message-ID: <6651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6651
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nix-prefetch-git` always produces `<hash>-git-export` (i.e., `name = "git-export"`), whereas `fetchgit` tries to do fancy things with the basename of the repo URL and the git revision.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6651
