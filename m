From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Sat, 23 Jun 2018 19:14:15 +0000
Message-ID: <42407.c399701994@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-399701994
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @Ericson2314 do you think we could add at least 1 cross compiled NixOS to release-cross.nix? It would add a little bit of cost but it is the ultimate test of whether our cross toolchain actually works.

I also want to merge release-cross.nix into release.nix so that we can hold up the channel when someone accidentally cross break cross but that first requires it to work in the first place.
