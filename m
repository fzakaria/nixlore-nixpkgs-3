From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] giac, xcas: init at 1.4.9
Date: Sat, 30 Sep 2017 10:43:57 +0000
Message-ID: <29947.rc142003641@nixpkgs.nixlore.dev>
In-Reply-To: <29947.patch.0c14753a4a12@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev> <29947.patch.0c14753a4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947#discussion_r142003641
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A free computer algebra system (CAS)";
> +    homepage = "https://www-fourier.ujf-grenoble.fr/~parisse/giac.html";
> +    license = licenses.gpl3Plus;
> +    ## xcas is buildable on darwin but there are specific instructions I could
> +    ## not test
> +    platforms = platforms.linux;
> +  };

Add `maintainers`.
