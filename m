From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Fri, 31 Mar 2023 13:45:59 +0000
Message-ID: <34308.c1491951028@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-1491951028
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde it's a old thread but there is still no way of making aspell work from a nix-shell for developpement, we have to install it with nix-env which isn't practical imo.
