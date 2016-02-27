From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing icons in tortoisehg toolbar
Date: Sat, 27 Feb 2016 16:59:01 +0000
Message-ID: <13507.c189682424@nixpkgs.nixlore.dev>
In-Reply-To: <13507@nixpkgs.nixlore.dev>
References: <13507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13507#issuecomment-189682424
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an idiom for "show me the dependency tree of this package"?

p.s. yes: `nix-store -q --tree $(nix-instantiate '<nixpkgs>' -A tortoisehg)`

ref [Cheatsheet in the nix wiki](https://nixos.org/wiki/Cheatsheet)
