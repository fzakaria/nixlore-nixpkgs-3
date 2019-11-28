From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Thu, 28 Nov 2019 06:59:14 +0000
Message-ID: <74274.rc351616304@nixpkgs.nixlore.dev>
In-Reply-To: <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev> <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#discussion_r351616304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owl-base/default.nix b/pkgs/development/ocaml-modules/owl-base/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = "owl";
> +    rev    = version;
> +    sha256 = "1v4jfn3w18zq188f9gskx9ffja3xx59j2mgrw6azp8lsbqixg5xk";
> +  };
> +
> +  propagatedBuildInputs = [ stdlib-shims ];
> +
> +  minimumSupportedOcamlVersion = "4.06.0";

```suggestion
  minimumOCamlVersion = "4.06";
```
