From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Thu, 28 Nov 2019 07:00:12 +0000
Message-ID: <74274.rc351616640@nixpkgs.nixlore.dev>
In-Reply-To: <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev> <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#discussion_r351616640
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owl-base/default.nix b/pkgs/development/ocaml-modules/owl-base/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildDunePackage rec {
> +  pname = "owl-base";
> +  version = "0.7.1";
> +
> +  owner = "owlbarn";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;

```suggestion
    owner = "owlbarn";
```
