From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby-1.9.3 and bundler install issues
Date: Thu, 26 Feb 2015 20:16:39 +0000
Message-ID: <6577.c76261229@nixpkgs.nixlore.dev>
In-Reply-To: <6577@nixpkgs.nixlore.dev>
References: <6577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6577#issuecomment-76261229
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the second solution (removing the `-`) doesn't seem to follow how nix packages are set up. But then there is the issue of specifying the version the `ruby-bundler` depends on.
