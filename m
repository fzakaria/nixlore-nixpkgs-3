From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:06:46 +0000
Message-ID: <32760.rc157376832@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376832
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage    = "http://nathangrigg.github.io/arxiv2bib";
> +    description = "Get arXiv.org metadata in BibTeX format";
> +    license     = stdenv.lib.licenses.bsd;
> +    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
> +    platforms   = stdenv.lib.platforms.unix;

why only .unix?
