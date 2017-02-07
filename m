From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: init at 2017-01-05
Date: Tue, 07 Feb 2017 03:57:31 +0000
Message-ID: <22468.rc99741332@nixpkgs.nixlore.dev>
In-Reply-To: <22468.rc99580646@nixpkgs.nixlore.dev>
References: <22468@nixpkgs.nixlore.dev> <22468.rc99580646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22468#discussion_r99741332
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souper/default.nix b/pkgs/development/compilers/souper/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner  = "google";
> +    repo   = "souper";
> +    rev    = "1be75fe6a96993b57dcba038798fe6d1c7d113eb";
> +    sha256 = "0r8mjb88lwz9a3syx7gwsxlwfg0krffaml04ggaf3ad0cza2mvm8";
> +  };
> +
> +  buildInputs = [
> +    cmake

Excellent point, as a person who has worked heavily on Nix cross-compilation to Windows I really should have remembered that fact.
