From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Tue, 30 Jul 2019 20:03:25 +0000
Message-ID: <62708.rc308917115@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc308091659@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc308091659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308917115
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bcompare";
> +  version = "4.2.10.23938";
> +
> +  src = fetchurl {
> +    url = "https://www.scootersoftware.com/${pname}-${version}_amd64.deb";
> +    sha256 = "5471d2bcb9494830bc706a940c8a598ecf7a1e56aa7e26c2694048b568d045a0";

done
