From: "oida" <oida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 20:43:56 +0000
Message-ID: <33141.rc158996862@nixpkgs.nixlore.dev>
In-Reply-To: <33141.rc158981639@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.rc158981639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r158996862
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/doc/anarchism/html
> +    mkdir $out/share/doc/anarchism/markdown
> +    mkdir -p $out/share/applications/
> +    cp -r html $out/share/doc/anarchism/
> +    cp -r markdown $out/share/doc/anarchism/

done.
