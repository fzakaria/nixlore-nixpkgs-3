From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autofs documentation incorrect
Date: Mon, 10 Jul 2017 10:18:54 +0000
Message-ID: <27202.c314065681@nixpkgs.nixlore.dev>
In-Reply-To: <27202@nixpkgs.nixlore.dev>
References: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202#issuecomment-314065681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is only the module not the package itself, which looks a little bit scary:

https://github.com/NixOS/nixos/blob/master/modules/services/misc/autofs.nix#L98

From your description it sounds like your are referring to the package.
