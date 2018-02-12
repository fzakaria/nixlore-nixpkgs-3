From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 12 Feb 2018 09:23:16 +0000
Message-ID: <33700.c364867575@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-364867575
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij coming to think of it, it might be better if `eval-config.nix` uses `config.nixpkgs.pkgs` instead of its own `pkgsModule`. It should probably keep the `pkgs` argument for now though.
