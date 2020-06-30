From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 17:43:51 +0000
Message-ID: <50891.c651944289@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-651944289
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg: Okay, this is going into a similar direction of [Nix-dns](https://discourse.nixos.org/t/nix-dns-a-nix-dsl-for-dns-zone-files/2466) now, except that you're using "list of X" versus "attribute set of X" and a few other semantic differences.

However, I'm not even sure if anyone would even want Nix-dns or even my implementation for that matter, so maybe I should have made it more clear earlier:

**Please *stop* wasting your time going forward with this** until at least **one** of the reviewers here thinks this is heading into the right direction.

I personally had lots of pull request going into the trash bin as well, even ones that were less controversial than this one, and if I parse the comments here correctly I think this is leading nowhere.
