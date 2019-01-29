From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-extensible-records: init at 1.2.0
Date: Tue, 29 Jan 2019 18:04:44 +0000
Message-ID: <54602.rc251950433@nixpkgs.nixlore.dev>
In-Reply-To: <54602.rc251186782@nixpkgs.nixlore.dev>
References: <54602@nixpkgs.nixlore.dev> <54602.rc251186782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54602#discussion_r251950433
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-extensible-records/default.nix b/pkgs/development/coq-modules/coq-extensible-records/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, coq }:
> +
> +stdenv.mkDerivation {
> +  name = "coq${coq.coq-version}-coq-extensible-records-1.2.0";
> +
> +  src = fetchurl {
> +    url = https://github.com/gmalecha/coq-extensible-records/archive/1.2.0.tar.gz;

Ah, good to know, I will change it!
