From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] my-env/default.nix: fix "sdl-env" vs "env-sdl" topo
Date: Sat, 23 Feb 2013 11:40:35 +0000
Message-ID: <333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my-env/default.nix lists an example on how to create an SDL environment
that can be installed with "nix-env -i sdl-env". That is actually wrong
and will not work. The correct command is "nix-env -i env-sdl".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333
base-commit: 7d5056f8a3cf76b20d9b24e6644f2fc7fdf4a0f8
