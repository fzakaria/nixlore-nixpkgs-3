From: "jitwit" <jitwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-matchable: init at 1.0
Date: Wed, 11 Dec 2019 17:44:01 +0000
Message-ID: <73419.rc356741041@nixpkgs.nixlore.dev>
In-Reply-To: <73419.rc354992228@nixpkgs.nixlore.dev>
References: <73419@nixpkgs.nixlore.dev> <73419.rc354992228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73419#discussion_r356741041
X-GitHub-Login: jitwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/chez-modules/chez-matchable/default.nix b/pkgs/development/chez-modules/chez-matchable/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "chez-matchable";
> +  version = "1.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/fedeinthemix/chez-matchable.git";
> +    rev = "73e46432ae70ec72eba6ef116bd84ad9ee38b2f2";

Done! Otherwise it's ok?
