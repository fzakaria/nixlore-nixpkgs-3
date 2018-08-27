From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 14:18:10 +0000
Message-ID: <45497.rc212991672@nixpkgs.nixlore.dev>
In-Reply-To: <45497.rc212961458@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.rc212961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212991672
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    pname  = "pex";
> +    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
> +    inherit version;
> +  };
> +
> +  propagatedBuildInputs = [ setuptools wheel requests ];
> +

Thanks, I'll give it a try..
