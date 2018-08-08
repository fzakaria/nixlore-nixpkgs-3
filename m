From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sortedcontainers: 1.5.7 -> 2.0.4
Date: Wed, 08 Aug 2018 08:43:16 +0000
Message-ID: <44653.rc208501874@nixpkgs.nixlore.dev>
In-Reply-To: <44653.patch.5d485b34eed2@nixpkgs.nixlore.dev>
References: <44653@nixpkgs.nixlore.dev> <44653.patch.5d485b34eed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44653#discussion_r208501874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedcontainers/default.nix b/pkgs/development/python-modules/sortedcontainers/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  # tries to run tests for all python versions and uses virtualenv weirdly
> +  doCheck = false;
> +  #buildInputs = with self; [ tox nose ];
> +
> +  meta = {
> +    description = "Python Sorted Container Types: SortedList, SortedDict, and SortedSet";
> +    homepage = "http://www.grantjenks.com/docs/sortedcontainers/";

no quotes
