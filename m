From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does nixos have libicu-dev?
Date: Sun, 15 Jul 2018 07:09:09 +0000
Message-ID: <43555.c405072174@nixpkgs.nixlore.dev>
In-Reply-To: <43555@nixpkgs.nixlore.dev>
References: <43555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43555#issuecomment-405072174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, it is `icu.dev` but installing it with `nix-env` will not do you much good:

> Don't install libraries through nix-env or systemPackages. See https://nixos.wiki/wiki/FAQ/Libraries for details.
