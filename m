From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 0.17.14 -> 0.17.17
Date: Mon, 17 Jun 2019 21:09:11 +0000
Message-ID: <63340.rc294518561@nixpkgs.nixlore.dev>
In-Reply-To: <63340.patch.893f9090bc33@nixpkgs.nixlore.dev>
References: <63340@nixpkgs.nixlore.dev> <63340.patch.893f9090bc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63340#discussion_r294518561
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -4,13 +4,13 @@ with lib;
> [...]
>    pulumiArchPackage = {
>      "x86_64-linux" = {
>        url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-linux-x64.tar.gz";
> -      sha256 = "0pqmmd0p000qax5y1z83h6k292yad0cm8i1s4kb4z2kddn0p9nnv";
> +      sha256 = "1h1z8bngix1gvma3hahfyprrx3af5yncgvrsvr1cdsaa79bzvc5c";
>      };
>      "x86_64-darwin" = {
>        url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-darwin-x64.tar.gz";

sha256 of this URL would be ``0pipykwpqqnhqg28s27lnkbrm55rshf25ikil7ycwq05p9ynf5gq``. This will fail for darwin.
