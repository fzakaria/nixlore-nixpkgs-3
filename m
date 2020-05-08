From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 08 May 2020 09:23:11 +0000
Message-ID: <86376.c625726598@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-625726598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added vendorSha256 support to nix-update: https://github.com/Mic92/nix-update This makes migration a bit faster:

Example:

```
nix-update --version=skip terragrunt
```
