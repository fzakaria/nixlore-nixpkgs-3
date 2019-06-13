From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package qt4 requires missing patch
Date: Thu, 13 Jun 2019 15:28:02 +0000
Message-ID: <63084.c501752668@nixpkgs.nixlore.dev>
In-Reply-To: <63084@nixpkgs.nixlore.dev>
References: <63084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63084#issuecomment-501752668
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably obvious to the maintainers but useful to anyone else affected: I was able to get the patch from the cache with
```
nix-env -i /nix/store/c2nqm32ihiyd08fw7dkqw661yn58vsrx-qt4-gcc6.patch --option binary-caches https://cache.nixos.org
```
