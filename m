From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Thu, 01 Sep 2022 12:32:59 +0000
Message-ID: <54707.c1234216799@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1234216799
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew 
> Use boot.tmpOnTmpfsSize in configuration.nix

That is a percentage, [right](https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=boot.tmpOnTmpfsSize)? Setting that to 100% would mean what size? I tried it and /tmp appears to be 1.9G.
