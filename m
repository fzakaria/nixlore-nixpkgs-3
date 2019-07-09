From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Tue, 09 Jul 2019 10:06:06 +0000
Message-ID: <64457.c509580128@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509580128
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here is what I'm getting: https://gist.github.com/zacts/05814823b4d81fe251c850a11013015c.
I modified default.nix to contain rake, which prevented an error. I also used: `$ $(nix-build '<nixpkgs>' -A bundix --no-out-link)/bin/bundix --magic` to generate the gemset.nix. I'll look into this more tomorrow. Thanks.
