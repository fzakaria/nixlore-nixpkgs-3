From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Wed, 25 Dec 2019 21:52:32 +0000
Message-ID: <35362.c568933892@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-568933892
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying: `nix-build -I nixos-config=/mnt/etc/nixos/configuration.nix '<nixos>' -A system`
But this gives me an error of `expression does not evaluate to a derivation (or a set or list of those)`?
