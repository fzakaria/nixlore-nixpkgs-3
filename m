From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea startup is broken
Date: Mon, 02 Dec 2019 19:04:43 +0000
Message-ID: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gitea fails to start due to a too restrictive systemd setup

**To Reproduce**
`nix-build nixos/tests/gitea.nix`

Looks like #63840 is a bit too restrictive. :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74849
