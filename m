From: "Tyriar" <Tyriar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode version is out of date
Date: Wed, 18 May 2016 21:31:08 +0000
Message-ID: <15548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15548
X-GitHub-Login: Tyriar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rev is set to v1.0.0 https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/default.nix#L5, v1.1.1 is now out.

It will also need to symlink `./bin/code` instead of `./code` as the bin command as part of this update.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15548
