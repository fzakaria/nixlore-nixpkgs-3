From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aragorn: init at 1.2.38
Date: Wed, 10 Apr 2019 03:14:40 +0000
Message-ID: <58354.rc273776013@nixpkgs.nixlore.dev>
In-Reply-To: <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
References: <58354@nixpkgs.nixlore.dev> <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58354#discussion_r273776013
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "aragorn";
> +
> +  src = fetchurl {
> +    url = "http://mbio-serv2.mbioekol.lu.se/ARAGORN/Downloads/${pname}${version}.tgz";
> +    sha256 = "09i1rg716smlbnixfm7q1ml2mfpaa2fpn3hwjg625ysmfwwy712b";
> +  };
> +
> +  buildInputs = [ gcc ];

This isn't required.
