From: "antislava" <antislava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Files with names matching "nix-shell*" with shebangs exhibit unexpected behaviour
Date: Mon, 04 Feb 2019 23:45:28 +0000
Message-ID: <55239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55239
X-GitHub-Login: antislava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, none of the examples of nix-shell shebangs usage from the `nixpkgs` manual work as expected if put in a file matching `nix-shell*` (usually with `error: undefined variable ...`)

The problems disappear after the name is changed to any other. 

$ nixos-version
19.03pre167858.f2a1a4e93be (Koi)
$ nix --version
nix (Nix) 2.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55239
