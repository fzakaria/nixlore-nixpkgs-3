From: "mhuesch" <mhuesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.sudo.extraRules doesn't work correctly
Date: Mon, 17 Apr 2023 13:42:50 +0000
Message-ID: <58276.c1511376174@nixpkgs.nixlore.dev>
In-Reply-To: <58276@nixpkgs.nixlore.dev>
References: <58276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58276#issuecomment-1511376174
X-GitHub-Login: mhuesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also unable to replicate this - just rewrote the workaround to use `extraRules` and everything works as expected. yay :tada: 

I seem to be tracking nixos-22.11 on [this commit](https://github.com/NixOS/nixpkgs/commit/9d692a724e74d2a49f7c985132972f991d144254) from my flake.
