From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pantheon update script
Date: Sun, 22 Dec 2019 23:52:17 +0000
Message-ID: <76192.c568313777@nixpkgs.nixlore.dev>
In-Reply-To: <76192@nixpkgs.nixlore.dev>
References: <76192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76192#issuecomment-568313777
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kjuvi Btw, you can run
```
nix-shell maintainers/scripts/update.nix --argstr  maintainer kjuvi
```
to use this script to update the packages.

> https://nixos.org/nixpkgs/manual/ `passthru.updateScript`.
