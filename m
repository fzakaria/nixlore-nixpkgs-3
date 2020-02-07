From: "eadmaster" <eadmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Force instaling binary packages only
Date: Fri, 07 Feb 2020 23:17:16 +0000
Message-ID: <79483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79483
X-GitHub-Login: eadmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you ask Nix to install a package, it will first try to get it in pre-compiled form from a binary cache. By default, Nix will use the binary cache https://cache.nixos.org ; it contains binaries for most packages in Nixpkgs. Only if no binary is available in the binary cache, Nix will build the package from source.

is it possible to force installing binary/pre-compiled packages only and fail if not found?

Basically, the opposite of [this](https://github.com/NixOS/nixpkgs/issues/20542)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79483
