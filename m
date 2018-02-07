From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Explain how to login into built vm
Date: Wed, 07 Feb 2018 19:26:43 +0000
Message-ID: <34710.c363882248@nixpkgs.nixlore.dev>
In-Reply-To: <34710@nixpkgs.nixlore.dev>
References: <34710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34710#issuecomment-363882248
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies if users.mutableUsers = true. With mutableUsers = true everything works as expected (and you'll already have a password set up in your configuration.nix).
