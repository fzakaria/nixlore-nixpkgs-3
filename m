From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 22:37:29 +0000
Message-ID: <18162.c243924034@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-243924034
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach that sounded interesting was mentioned on the ML in this [message](http://lists.science.uu.nl/pipermail/nix-dev/2016-August/021506.html).

> Another solution is to abandon parsing of derivation name and include
> "meta" to derivation. Then the name and version representations can be
> included as meta.name and meta.version in whichever format is liked by
> maintainer.
