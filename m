From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-serve user added to nix-daemon allowed users
Date: Thu, 17 Dec 2015 12:12:16 +0000
Message-ID: <11784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11784
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the nix-serve user in the allowed users of the Nix daemon,
it will not have access to the Nix store, which will result in internal server errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11784
base-commit: a111fa517e3bff2e9b240c16f544d997b5e1c9dc
