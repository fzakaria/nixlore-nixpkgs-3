From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Fri, 18 Sep 2015 19:07:48 +0000
Message-ID: <6165.c141538096@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-141538096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Predefined hash?? Both tools use the basename of the URL as the default suffix after the dash. `nix-prefetch-url` doesn't (yet) allow you to override it.

We could alternatively agree on some sanitizing algorithm for both. (And this isn't just about spaces, actually the examples above do _not_ contain spaces.)
