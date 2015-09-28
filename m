From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails at startup
Date: Mon, 28 Sep 2015 12:28:43 +0000
Message-ID: <10074.c143728930@nixpkgs.nixlore.dev>
In-Reply-To: <10074@nixpkgs.nixlore.dev>
References: <10074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10074#issuecomment-143728930
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tested it, but with a pinned version of haskellPackages and `nix-shell -p pythonPackages.jupyter_client -p ihaskell --command "ipython notebook"`. Anyway, I'll test this some more tonight.

Also are these your results from running the commands in `nix-shell`?
