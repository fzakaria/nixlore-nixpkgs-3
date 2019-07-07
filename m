From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trivial-builders: support '/' in writeTextDir
Date: Sun, 07 Jul 2019 19:30:51 +0000
Message-ID: <64421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64421
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before one would get the following error

    nix-repl> pkgs.writeTextDir "share/my-file" "foo"
    error: invalid character '/' in name 'share/my-file'

Fixes #50347

CC @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64421
base-commit: 1aaa9ba3d82890315ab7ed9a094dd4c6eb2cb7a1
