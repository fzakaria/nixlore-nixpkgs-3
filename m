From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Mon, 15 Jan 2018 12:06:07 +0000
Message-ID: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### What is this?

#32424 reverted by #33006 brought back to you with laziness and `meta.evaluates` of #33057.
Closes #33007.

###### Things done

- [X] Seems to work.
- [X] `configuration.nix(5)` manual builds on x86_64-linux.
- [ ] `configuration.nix(5)` manual builds on aarch64-linux.

Please check the last item with OfBorg before merging, I'm too lazy to rebuild aarch64 stdenv just to test this.

---

/cc @grahamc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33898
base-commit: 84a6d8a7185c902f2fc3b26ff83aea1911cdffa5
