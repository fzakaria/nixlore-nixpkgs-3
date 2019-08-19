From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdfkit: 0.5.0 -> 0.6.1
Date: Mon, 19 Aug 2019 18:05:29 +0000
Message-ID: <66928.rc315340689@nixpkgs.nixlore.dev>
In-Reply-To: <66928.patch.b72b20783896@nixpkgs.nixlore.dev>
References: <66928@nixpkgs.nixlore.dev> <66928.patch.b72b20783896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66928#discussion_r315340689
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfkit/default.nix b/pkgs/development/python-modules/pdfkit/default.nix
> @@ -5,12 +5,12 @@
> [...]
> -  version = "0.5.0";
> +  version = "0.6.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    extension = "zip";
> -    sha256 = "1p1m6gp51ql3wzjs2iwds8sc3hg1i48yysii9inrky6qc3s6q5vf";
> +    extension = "tar.gz";

this is the default case, you can remove
```suggestion
```
