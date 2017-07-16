From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Allow overriding the derivation of neovim even through the c...
Date: Sun, 16 Jul 2017 10:12:41 +0000
Message-ID: <27056.c315599354@nixpkgs.nixlore.dev>
In-Reply-To: <27056@nixpkgs.nixlore.dev>
References: <27056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27056#issuecomment-315599354
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it would be better to always have a wrapper, but as it is now changing it may break configurations. Actually the best way would be for the wrapper to use `pkgs.neovim` instead of the locally declared neovim, but this seems tricky to me.
