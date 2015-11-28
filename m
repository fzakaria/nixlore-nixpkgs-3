From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: hash mismatch setuptools 18.2, Python 2.7
Date: Sat, 28 Nov 2015 11:03:05 +0000
Message-ID: <11320.c160276849@nixpkgs.nixlore.dev>
In-Reply-To: <11320@nixpkgs.nixlore.dev>
References: <11320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11320#issuecomment-160276849
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, hash should be `07avbdc26yl2a46s76fc7m4vg611g8sh39l26x9dr9byya6sb509`. Can you run `nix-store --repair --verify` as root?
