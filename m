From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Mon, 17 Nov 2014 22:44:39 +0000
Message-ID: <5021.c63390859@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63390859
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that using for example `environment.variables` could work but the scattered perimeter issue remains...

Here is a sample I tested - https://github.com/ardumont/dot-files/blob/master/nixos/dagobah/network.nix#L4-L7.

(this generates a file sourced from /etc/profile which contains the needed proxy env.)
