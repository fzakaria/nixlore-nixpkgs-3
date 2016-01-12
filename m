From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] programs.zsh: allow override of history defaults
Date: Tue, 12 Jan 2016 08:10:47 +0000
Message-ID: <12328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12328
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current implementation it is not possible for interactiveShellInit to override History defaults. The only way to change these _defaults_ right now is to use an extra  in  `$HOME/.zshrc` 
This pull-request changes the order of execution to support configuration override via `interactiveShellInit` and `promptInit`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12328
base-commit: 1d02daf9b000278d5907949e3e79888c30a131b2
