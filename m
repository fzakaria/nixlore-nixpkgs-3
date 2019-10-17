From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.praw: 6.3.1 -> 6.4.0
Date: Thu, 17 Oct 2019 12:01:39 +0000
Message-ID: <71276.rc335962824@nixpkgs.nixlore.dev>
In-Reply-To: <71276.patch.7590bf4f78d5@nixpkgs.nixlore.dev>
References: <71276@nixpkgs.nixlore.dev> <71276.patch.7590bf4f78d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71276#discussion_r335962824
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/praw/6.3.nix b/pkgs/development/python-modules/praw/6.3.nix
> @@ -0,0 +1,54 @@
> [...]
> +    six
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python Reddit API wrapper";
> +    homepage = "https://praw.readthedocs.org/";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

please remove platforms
