From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Sun, 27 Aug 2017 16:35:35 +0000
Message-ID: <27982.c325209329@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-325209329
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny it works from `configuration.nix` with nixpkgsVersion "17.09pre113138.96457d26dd" with your configuration. So why does it break in home-manager… I'm gonna check the home-manager sources.
