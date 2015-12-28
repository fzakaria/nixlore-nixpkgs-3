From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: string quoting in `Man configuration.nix` is broken
Date: Mon, 28 Dec 2015 08:50:11 +0000
Message-ID: <11965.c167516154@nixpkgs.nixlore.dev>
In-Reply-To: <11965@nixpkgs.nixlore.dev>
References: <11965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11965#issuecomment-167516154
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the definition is wrong, it should use `lib.literalExample` in `nixos/modules/config/sysctl.nix`
