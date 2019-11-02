From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Sat, 02 Nov 2019 09:26:06 +0000
Message-ID: <72455.rc341804673@nixpkgs.nixlore.dev>
In-Reply-To: <72455.rc341787414@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.rc341787414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341804673
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trac/default.nix b/pkgs/tools/misc/trac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    git
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "Integrated SCM, wiki, issue tracker and project environment";
> +    homepage = "https://trac.edgewall.org/";
> +    license = licenses.bsd2;

Ooooh, got it - thank you! :)
