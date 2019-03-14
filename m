From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junkie: init at 2.8.0
Date: Thu, 14 Mar 2019 19:12:07 +0000
Message-ID: <57510.rc265726555@nixpkgs.nixlore.dev>
In-Reply-To: <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
References: <57510@nixpkgs.nixlore.dev> <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57510#discussion_r265726555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/junkie/default.nix b/pkgs/tools/networking/junkie/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "GUILECACHEDIR=\${out}/lib/guile/ccache"
> +  ];
> +
> +  meta = {
> +    description = "Deep packet inspection swiss-army knife";
> +    homepage = "https://github.com/rixed/junkie";
> +    license = stdenv.lib.licenses.agpl3Plus;
> +    maintainers = [ "rixed-github@happyleptic.org" ];

Add yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) instead in a separate first commit in this PR.
