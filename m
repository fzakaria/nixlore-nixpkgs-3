From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc testsuite fails on hydra
Date: Sat, 23 Mar 2019 13:48:39 +0000
Message-ID: <58112.c475871203@nixpkgs.nixlore.dev>
In-Reply-To: <58112@nixpkgs.nixlore.dev>
References: <58112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58112#issuecomment-475871203
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm rather certain that it's not directly related to my bump. The `hydra.nixos.org` instance [uses the package and module from `nixos/hydra` directly](https://github.com/NixOS/nixos-org-configurations/blob/f876f4f92a7d9fe6d65f77638c11350f541955e0/delft/hydra.nix#L6-L8).

However there's still the possibility of a Hydra bug. I'll run this on my own Hydra later that afternoon.
