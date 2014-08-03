From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] move libid3tag's pkgconfig file into its nix-expression directory
Date: Sun, 03 Aug 2014 13:11:19 +0000
Message-ID: <3442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3442
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I recently made a change to libid3tag https://github.com/NixOS/nixpkgs/blob/2d31046a40e2ae5546971728477a0a1a17c49e08/pkgs/development/libraries/libid3tag/default.nix#L17-L35. I didn't know that you could reference files in the directory of the current nix-expression. I think that makes a little bit prettier.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3442
base-commit: 928f293e6e5fc4a90d95958c286168ea2a1e89b9
