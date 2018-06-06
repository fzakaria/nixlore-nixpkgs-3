From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Wed, 06 Jun 2018 22:17:54 +0000
Message-ID: <35362.c395231867@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-395231867
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but I feel like `nixos-install` ignores `--option …` flags completely. For example, when I'm trying to speed up the install like that `nixos-install --option extra-binary-caches http://my-server:8080 --option require-sigs false` it just ignores it and downloads everything from `https://cache.nixos.org`, which is long and expensive (at least for me :disappointed: ). Same options used with `nix-env` do work and everything gets downloaded lightning-fast.
