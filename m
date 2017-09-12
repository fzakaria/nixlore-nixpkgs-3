From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add new top-level package set for headless packages
Date: Tue, 12 Sep 2017 20:07:52 +0000
Message-ID: <29283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29283
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package set itself is currnetly fairly small and taken from the no-x-libs.nix module that we already had.

Should address https://github.com/NixOS/nixpkgs/issues/29135. Ideally I'd prefer to move towards something more like #12877 but that seemed like a much bigger bite, and this could always move to using that once implemented.

cc @edolstra @vcunat 

P.S: I'm feeling pretty good about the branch name I picked. Anyone enjoy Harry Potter?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29283
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
