From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 22:59:54 +0000
Message-ID: <51796.rc240824591@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240824591
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +
> +  buildInputs = [
> +    python3 glib check
> +  ];
> +

Missing `meta` attribute. Same goes for `libsigrok4dsl.meta`.
