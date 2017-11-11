From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: init at 0.1
Date: Sat, 11 Nov 2017 16:12:42 +0000
Message-ID: <31518.rc150386963@nixpkgs.nixlore.dev>
In-Reply-To: <31518.rc150385600@nixpkgs.nixlore.dev>
References: <31518@nixpkgs.nixlore.dev> <31518.rc150385600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31518#discussion_r150386963
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-bash-completions/default.nix b/pkgs/shells/nix-bash-completions/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/bash-completion/completions
> +    cp _* $out/share/bash-completion/completions
> +  '';
> +
> +  meta = {

Thanks, that make sense. Made both changes in a new PR.
