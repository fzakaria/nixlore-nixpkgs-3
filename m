From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfx: init at 1.3.1
Date: Fri, 13 Jul 2018 11:14:34 +0000
Message-ID: <42815.rc202318695@nixpkgs.nixlore.dev>
In-Reply-To: <42815.patch.6b8b6b63cb1d@nixpkgs.nixlore.dev>
References: <42815@nixpkgs.nixlore.dev> <42815.patch.6b8b6b63cb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42815#discussion_r202318695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfx/default.nix b/pkgs/development/python-modules/pdfx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Extract references (pdf, url, doi, arxiv) and metadata from a PDF.";

no full stop: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
