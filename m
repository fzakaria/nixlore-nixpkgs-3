From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.gensim: init at 2.1.0
Date: Mon, 12 Jun 2017 09:53:59 +0000
Message-ID: <26525.rc121352079@nixpkgs.nixlore.dev>
In-Reply-To: <26525.patch.cbbdc7d3eb6c@nixpkgs.nixlore.dev>
References: <26525@nixpkgs.nixlore.dev> <26525.patch.cbbdc7d3eb6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26525#discussion_r121352079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3189,6 +3189,22 @@ in {
> [...]
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "126s53fkpx04f33a829yqqk8fj4png3qwg4m66cvlmhmwc8zihb4";
> +    };
> +    doCheck = false;
> +    meta = {
> +      description = "Bz2file is a Python library for reading and writing bzip2-compressed files";
> +      license = "apache";

`licenses.asl20`?
