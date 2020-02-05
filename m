From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey: init at 0.1.3
Date: Wed, 05 Feb 2020 15:57:24 +0000
Message-ID: <79281.rc375344793@nixpkgs.nixlore.dev>
In-Reply-To: <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
References: <79281@nixpkgs.nixlore.dev> <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79281#discussion_r375344793
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hey/default.nix b/pkgs/tools/networking/hey/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +        repo = pname;
> +        rev = "v${version}";
> +        sha256 = "06w5hf0np0ayvjnfy8zgy605yrs5j326nk2gm0fy7amhwx1fzkwv";
> +    };
> +
> +    modSha256 = "0a00kcyagqczw0vhl8qs2xs1y8myw080y9kjs4qrcmj6kibdy55q";
> +
> +    meta = with lib; {

I believe `platforms` is missing in the `meta` section.
