From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.printbox: 0.2 -> 0.4
Date: Fri, 21 Feb 2020 18:17:51 +0000
Message-ID: <73705.rc382732073@nixpkgs.nixlore.dev>
In-Reply-To: <73705.rc382629562@nixpkgs.nixlore.dev>
References: <73705@nixpkgs.nixlore.dev> <73705.rc382629562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73705#discussion_r382732073
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
> @@ -1,19 +1,19 @@
> [...]
>    minimumOCamlVersion = "4.05";
>  
>    src = fetchFromGitHub {
>      owner = "c-cube";
>      repo = pname;
> -    rev = version;
> -    sha256 = "16nwwpp13hzlcm9xqfxc558afm3i5s802dkj69l9s2vp04lgms5n";
> +    rev = "v${version}";

It seems that the revision at upstream has changed after the PR was first written. Fixed now.
