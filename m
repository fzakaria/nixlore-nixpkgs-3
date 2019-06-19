From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 22:17:39 +0000
Message-ID: <63504.rc295546877@nixpkgs.nixlore.dev>
In-Reply-To: <63504.rc295503889@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev> <63504.rc295503889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504#discussion_r295546877
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
> +  };
> +
> +  doCheck = false;

Thank you!
Yeah I have a slew of PRs from a big collection of modules I added at work.
I want to get them all contributed but I'm pretty unfamiliar with the "norms" of contributing (despite reading the guide several times).

Maybe you can clear this up: is it best for me to submit one big PR with all of my new modules? (About 6 or 7 Python modules). Alternatively should I make PRs 1 at a time while I wait for each dependency in the chain to be merged?
What is the deal with the maintainers list? I have tried to add myself on other PRs for like a year now and every time they tell me to remove it. Am I supposed to add myself as a maintainer on a separate PR? When I tried that before it was also rejected for some reason... Is the idea that I just push code anonymously until I have a fat collection of packages that I finally "claim" from my past PRs?

I appreciate any advice you can spare.
