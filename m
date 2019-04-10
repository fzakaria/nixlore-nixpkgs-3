From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sh: ps: command not found on darwin
Date: Wed, 10 Apr 2019 23:21:42 +0000
Message-ID: <59289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59289
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`sh: ps: command not found` when using CMake derivation.  Possible regression of: https://github.com/NixOS/nixpkgs/issues/2561

### Steps to reproduce

`git clone https://github.com/sheeldotme/reproduction-nix-59289.git`
`cd reproduction-nix-59289`
`nix-build`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(sheelpatel): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/sheelpatel/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59289
