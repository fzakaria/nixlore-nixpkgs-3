From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Thu, 14 Apr 2016 20:30:46 +0000
Message-ID: <10874.c210135538@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-210135538
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bootSystem could have a pkgs attribute. I'm not sure how that would work exactly.

Still trying to clarify my thoughts on the other stuff, but let me start here. This should be nested the other way around — the concept of a boot system makes no sense without packages for the boot system. Nix can only run code on a given platform if pacakges (or "imaginary" impure packages) exist for that platform.
