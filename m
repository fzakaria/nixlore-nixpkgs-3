From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packagekit not compiling with Nix-backend enabled
Date: Sun, 17 Jun 2018 01:18:04 +0000
Message-ID: <21230.c397848089@nixpkgs.nixlore.dev>
In-Reply-To: <21230@nixpkgs.nixlore.dev>
References: <21230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21230#issuecomment-397848089
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would anyone else like to adopt maintainership of PackageKit? I have authored https://github.com/hughsie/PackageKit/commit/f31ab6e8636b991e867a6adcd5dc5cda521f0830 which should fix this (although it's not extensively tested). It will hopefully be released soon. Ideally someone could integrate the new ```nix search``` & its JSON db here, but I haven't looked at it.
