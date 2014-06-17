From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Tue, 17 Jun 2014 12:06:41 +0000
Message-ID: <528.c46298186@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-46298186
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to do: $ nix-env -i python2.7-setuptools
