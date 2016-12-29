From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Thu, 29 Dec 2016 08:38:56 +0000
Message-ID: <21398.rc94112253@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.25589f3d4604@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.25589f3d4604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r94112253
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scruffington/default.nix b/pkgs/development/python-modules/scruffington/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Scruffy. The janitor";
> +    homepage    = "https://github.com/snare/scruffy";
> +    license     = licenses.mit;
> +    platforms   = platforms.linux;
> +  };
> +  propagatedBuildInputs = [ pyyaml six nose ];

nose as runtime dependency  (read: install_requires)? Or only for tests?
