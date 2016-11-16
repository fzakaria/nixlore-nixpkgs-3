From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fetchpypi: fetch tarballs from pypi
Date: Wed, 16 Nov 2016 19:59:07 +0000
Message-ID: <20481.rc88318825@nixpkgs.nixlore.dev>
In-Reply-To: <20481.patch.70b41ef707c8@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev> <20481.patch.70b41ef707c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481#discussion_r88318825
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/support/fetchpypi/hashes.json b/pkgs/development/python-modules/support/fetchpypi/hashes.json
> @@ -0,0 +1,187 @@
> +{
> +  "Cycler": {
> +    "sha256": "cd7b2d1018258d7247a71425e9f26463dfb444d411c39569972f4ce586b0c9d8",
> +    "url": "https://files.pythonhosted.org/packages/c2/4b/137dea450d6e1e3d474e1d873cd1d4f7d3beed7e0dc973b06e8e10d32488/cycler-0.10.0.tar.gz",

We can get rid of the urls by relying on the translator.
