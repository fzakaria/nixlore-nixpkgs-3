From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/ofono: various improvements
Date: Fri, 23 Aug 2019 16:55:08 +0000
Message-ID: <67358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of https://github.com/NixOS/nixpkgs/pull/66565

Added support for ofono plug-ins:

```nix
{ pkgs, ... }: {
  services.ofono.enable = true;
  services.ofono.plugins = [ pkgs.modem-manager-gui ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67358
base-commit: a8d3aebdce8a2ffb0134fac33e2e9da18aebeb06
