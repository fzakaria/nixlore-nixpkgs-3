From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Go packages, buildGoPackage
Date: Wed, 26 Aug 2015 17:48:05 +0000
Message-ID: <6119.c135121447@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119#issuecomment-135121447
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `$ nix-build -A packer|&grep "cannot find package" | sed -E 's/cannot find package "(.*)" in any of:/\1/'| cut -d " " -f 2|sort|uniq` to get a list of buildInputs
