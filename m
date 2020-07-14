From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Tue, 14 Jul 2020 09:14:34 +0000
Message-ID: <83021.rc454217946@nixpkgs.nixlore.dev>
In-Reply-To: <83021.rc453760968@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.rc453760968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r454217946
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      owner = "Kerenoc";
> +      repo = "GCstar";
> +      rev = "v${version}";
> +      sha256 = "1vqfff33sssvlvsva1dflggmwl00j5p64sn1669f9wrbvjkxgpv4";
> +    };
> +
> +  perlDeps = [
> +    perl

Now it makes use of `perl` from `perlPackages`
