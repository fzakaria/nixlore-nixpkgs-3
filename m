From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.7 -> 0.11.8
Date: Thu, 02 Apr 2020 13:14:24 +0000
Message-ID: <45117.rc402302314@nixpkgs.nixlore.dev>
In-Reply-To: <45117.rc210658719@nixpkgs.nixlore.dev>
References: <45117@nixpkgs.nixlore.dev> <45117.rc210658719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45117#discussion_r402302314
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -104,8 +104,8 @@ in rec {
> [...]
>    terraform_0_11 = pluggable (generic {
> -    version = "0.11.7";
> -    sha256 = "0q5gl8yn1f8fas1v68lz081k88gbmlk7f2xqlwqmh01qpqjxd42q";
> +    version = "0.11.8";
> +    sha256 = "1kdmx21l32vj5kvkimkx0s5mxgmgkdwlgbin4f3iqjflzip0cddh";
>      patches = [ ./provider-path.patch ];
>      passthru = { inherit plugins; };
>    });

Thanks, good to know. I already started to see plugins complaining about protocol versions so we'll probably drop 0.11 soon.
