From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sun, 15 Dec 2019 00:20:10 +0000
Message-ID: <75620.rc357945653@nixpkgs.nixlore.dev>
In-Reply-To: <75620.patch.dfc9845838ee@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.patch.dfc9845838ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357945653
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14864,6 +14864,16 @@ in
> [...]
> +    # Redwax collection 
> +    mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
> +    mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
> +    mod_csr = callPackage ../servers/http/apache-modules/mod_csr { };
> +    mod_ocsp = callPackage ../servers/http/apache-modules/mod_ocsp{ };
> +    mod_scep = callPackage ../servers/http/apache-modules/mod_scep { };
> +    mod_pkcs12= callPackage ../servers/http/apache-modules/mod_pkcs12 { };
> +    mod_spkac= callPackage ../servers/http/apache-modules/mod_spkac { };

whitespace issue here
