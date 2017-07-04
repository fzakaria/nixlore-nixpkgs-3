From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 06:09:09 +0000
Message-ID: <27094.rc125395045@nixpkgs.nixlore.dev>
In-Reply-To: <27094@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125395045
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mhyxqlkha98y8mi5zqcjg23r30mgdjdzs05lghbmqfdyvzjh1a3";
> +  };
> +
> +  doCheck = !stdenv.isDarwin;
> +
> +  # Remove test asizeof.flatsize(), broken and can be missed as

Not a sentence and please contact upstream for this.
