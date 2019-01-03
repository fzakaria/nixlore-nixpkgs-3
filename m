From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 03:39:31 +0000
Message-ID: <53261.rc244907991@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244907991
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  propagatedBuildInputs = [ python-Levenshtein ];
> +
> +  checkInputs = [ pycodestyle hypothesis pytest ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Fuzzy string matching for Python";
> +    homepage = https://github.com/seatgeek/fuzzywuzzy;
> +    license = license.gpl2;

```suggestion
    license = licenses.gpl2;
```
