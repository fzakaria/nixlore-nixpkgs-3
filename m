From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Fri, 21 Dec 2018 09:11:30 +0000
Message-ID: <43266.c449323655@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-449323655
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently use `packageOverrides` to declare a set of packages in my `~/.config/nixpkgs/config.nix` (explained [here](https://nixos.org/nixpkgs/manual/#sec-declarative-package-management)).

How would I do that - declaratively - with overlays? i.e. I don't want to have to run `nix-env` for each package in the overlay, but rather have a "meta-package" of sorts that bundles all the packages I want.
