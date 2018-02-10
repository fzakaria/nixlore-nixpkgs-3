From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Sat, 10 Feb 2018 14:48:45 +0000
Message-ID: <33700.c364660098@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-364660098
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't understand how this interacts with `nixos/lib/eval-config.nix`.
Does it still need the `pkgs` and `pkgsModule`?
