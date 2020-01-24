From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: init at unstable-2020-01-19
Date: Fri, 24 Jan 2020 12:32:41 +0000
Message-ID: <78039.rc370610886@nixpkgs.nixlore.dev>
In-Reply-To: <78039.rc370549834@nixpkgs.nixlore.dev>
References: <78039@nixpkgs.nixlore.dev> <78039.rc370549834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78039#discussion_r370610886
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/sfztools/sfizz";
> +    description = "SFZ jack client and LV2 plugin";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.all;

OK, done.
Also updated rev again. :)
