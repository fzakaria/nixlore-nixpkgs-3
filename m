From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 13:55:22 +0000
Message-ID: <42122.rc197612706@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.8f5f38747514@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.8f5f38747514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r197612706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    homepage = https://www.nongnu.org/skribilo/;
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.AndersonTorres ];
> +    platforms = platforms.unix;
> +  };
> +}
> +# TODO: Better Emacs and TeX integration

Maybe move this to the top, I almost missed this.
