From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Fri, 16 Nov 2018 20:38:44 +0000
Message-ID: <50427.c439520116@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439520116
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a backward-compatible way of tweaking the layout of `~/.nix-defexpr` (which is the legacy folder `nix-env` uses instead of `NIX_PATH`). With that change in mind we would:
* Keep the `nixos` root channel
* But allow to use the `nixpkgs.` prefix in `nix-env`
* And change all the doc to point to the `nixpkgs.` prefix

TBC
