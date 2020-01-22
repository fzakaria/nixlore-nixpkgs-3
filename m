From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Wed, 22 Jan 2020 03:48:39 +0000
Message-ID: <76886.rc369358876@nixpkgs.nixlore.dev>
In-Reply-To: <76886@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r369358876
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orderedmultidict/default.nix b/pkgs/development/python-modules/orderedmultidict/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    flake8
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gruns/orderedmultidict";
> +    description = "omdict is an ordered multivalue dictionary that retains method parity with Python's dict";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ ];

added yourself as maintainer
