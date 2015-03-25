From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.ghcWithPackages is removed by `nix-env -u`
Date: Wed, 25 Mar 2015 17:47:11 +0000
Message-ID: <6575.c86142485@nixpkgs.nixlore.dev>
In-Reply-To: <6575@nixpkgs.nixlore.dev>
References: <6575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6575#issuecomment-86142485
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for kicks, `lib.setName` is probably a neater way to accomplish the same thing. I also append a "-0" to the name just so that there is some version number.
