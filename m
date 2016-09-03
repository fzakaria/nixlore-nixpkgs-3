From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: cabal2nix: cannot create environment with a newer version of `brick`
Date: Sat, 03 Sep 2016 14:41:31 +0000
Message-ID: <18240.c244550189@nixpkgs.nixlore.dev>
In-Reply-To: <18240@nixpkgs.nixlore.dev>
References: <18240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18240#issuecomment-244550189
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your cabal file says `brick > 7`, not `brick > 0.7` - is that intentional?
