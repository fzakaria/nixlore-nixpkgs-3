From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 12:51:13 +0000
Message-ID: <56411.rc260269692@nixpkgs.nixlore.dev>
In-Reply-To: <56411.r207934938@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.r207934938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260269692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-wrapper/examples.nix b/pkgs/build-support/oci-wrapper/examples.nix
> @@ -0,0 +1,15 @@
> +# Examples of using the OCI container tools.
> +#
> +# To run the examples, simply call
> +#
> +#  $ nix-build '<nixpkgs>' -A dockerTools.examples.redis

```suggestion
#  $ nix-build '<nixpkgs>' -A ociTools.examples.redis
```
