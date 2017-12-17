From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:07:19 +0000
Message-ID: <32760.rc157376847@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376847
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  doCheck = false; # ImportError: No module named tests
> +
> +  meta = {
> +    homepage    = "http://bitbucket.org/rw_grim/pyparser";
> +    description = "A collection of classes to make it easier to parse text data in a pythonic way";
> +    license     = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
> +    platforms   = stdenv.lib.platforms.unix;

why only .unix?
