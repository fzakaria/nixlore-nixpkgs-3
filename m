From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils override withAllTargets does not work
Date: Sat, 24 Oct 2020 18:13:43 +0000
Message-ID: <82792.c716033694@nixpkgs.nixlore.dev>
In-Reply-To: <82792@nixpkgs.nixlore.dev>
References: <82792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82792#issuecomment-716033694
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe i am completely wrong about this, but I think since this works with `enableShared = false` the issue most likely comes from [here](https://github.com/NixOS/nixpkgs/blob/ec352ccff6be1f03fa07a1452d4781cd51966008/pkgs/development/tools/misc/binutils/default.nix#L140).
