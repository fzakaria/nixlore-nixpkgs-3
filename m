From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Tue, 21 Jan 2020 20:05:49 +0000
Message-ID: <78127.c576857261@nixpkgs.nixlore.dev>
In-Reply-To: <78127@nixpkgs.nixlore.dev>
References: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127#issuecomment-576857261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace does it mean that the fact that `nixos-rebuild` can see `git` is only because I have it in `systemPackackes`...? :/

By having `git` in `systemPackages` the realized configuration is resultant in a running system having `git`. In the install media you still have access to `nix-env` to install a package imperatively.
