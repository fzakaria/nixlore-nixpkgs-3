From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 11:57:34 +0000
Message-ID: <18837.rc80024672@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80024672
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnabo/default.nix b/pkgs/development/libraries/libnabo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "14w2jz9fvc45lc8i23y8a7lqawq132swl7lha5dhlwrlfj0cg82d";
> +  };
> +
> +  buildInputs = [cmake eigen boost];
> +
> +  enableParallelBuilding = true;
> +
> +  inherit eigen;

you can probably remove this
