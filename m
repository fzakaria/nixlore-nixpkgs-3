From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheel in separate function
Date: Thu, 11 Feb 2016 16:14:53 +0000
Message-ID: <12887.c182939232@nixpkgs.nixlore.dev>
In-Reply-To: <12887@nixpkgs.nixlore.dev>
References: <12887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12887#issuecomment-182939232
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's better to make enhancements when building from a nix-shell, it's possible to check if $IN_NIX_SHELL is set and then apply enhancements for developers. And this would avoid the more garbage issue.
