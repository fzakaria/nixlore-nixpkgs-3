From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sun, 15 Dec 2019 00:20:21 +0000
Message-ID: <75620.rc357945660@nixpkgs.nixlore.dev>
In-Reply-To: <75620.patch.dfc9845838ee@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.patch.dfc9845838ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357945660
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15127,6 +15137,14 @@ in
> [...]
> +  mod_ca = pkgs.apacheHttpdPackages.mod_ca;
> +  mod_crl = pkgs.apacheHttpdPackages.mod_crl;
> +  mod_csr = pkgs.apacheHttpdPackages.mod_csr;
> +  mod_ocsp = pkgs.apacheHttpdPackages.mod_ocsp;
> +  mod_scep = pkgs.apacheHttpdPackages.mod_scep;
> +  mod_spkac = pkgs.apacheHttpdPackages.mod_spkac;
> +  mod_pkcs12 = pkgs.apacheHttpdPackages.mod_pkcs12;
> +  mod_timestamp= pkgs.apacheHttpdPackages.mod_timestamp;

whitespace on the `=`
