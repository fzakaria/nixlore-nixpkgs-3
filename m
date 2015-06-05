From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .tnix file extension for nix files whose only purpose is to be copied elsewhere?
Date: Fri, 05 Jun 2015 13:52:17 +0000
Message-ID: <8190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8190
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to systematize our common wisdom about when it's okay to see `<nixpkgs>` and other `NIX_PATH` paths in nixpkgs. It seems like it's okay iff the file is going to get copied into a target filesystem. `import` could refuse to load such files, or issue warnings if it does. Someone could grep for `<path>` in nixpkgs periodically and make sure it only appears in .tnix files.

Is that silly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8190
