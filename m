From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of `throw` in all-packages.nix breaks nix-build with almost no information given
Date: Wed, 09 Aug 2017 18:58:12 +0000
Message-ID: <28076.c321349557@nixpkgs.nixlore.dev>
In-Reply-To: <28076@nixpkgs.nixlore.dev>
References: <28076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28076#issuecomment-321349557
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nix-build foo.nix` will just try to build everything returned by nix, in this case all of nixpkgs. 😄
