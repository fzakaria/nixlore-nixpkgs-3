From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zola 0.9.0 doesn't build on darwin
Date: Thu, 07 Nov 2019 12:19:35 +0000
Message-ID: <72972.c551056584@nixpkgs.nixlore.dev>
In-Reply-To: <72972@nixpkgs.nixlore.dev>
References: <72972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72972#issuecomment-551056584
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@killercup thanks for the report!
It seems like we need to do something like this: https://github.com/NixOS/nixpkgs/blob/06d3491d2a3acbff4af34c2c5b14e7f8a2f5a0ae/pkgs/development/libraries/libsass/default.nix#L12-L16
I'll have a look later today.
