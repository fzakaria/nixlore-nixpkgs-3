From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Extract NixOS options documentation generation to a function
Date: Thu, 08 Aug 2019 14:14:12 +0000
Message-ID: <66328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66328
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation is to support other repositories containing nixos
modules that would like to generate options documentation:

- nix-darwin
- private repos
- arion
- ??
 
Refs https://github.com/hercules-ci/arion/issues/10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66328
base-commit: 52453006a7023ab903491f3368848323edeffc34
