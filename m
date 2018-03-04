From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is `nixUnstable` necessary to build Hydra?
Date: Sun, 04 Mar 2018 13:18:17 +0000
Message-ID: <36230.c370228814@nixpkgs.nixlore.dev>
In-Reply-To: <36230@nixpkgs.nixlore.dev>
References: <36230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36230#issuecomment-370228814
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - Hydra uses Nix C++ api that has changed in nixUnstable. Right now it probably matches Nix 2.0 though :)
