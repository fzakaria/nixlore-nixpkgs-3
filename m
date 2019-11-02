From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Sat, 02 Nov 2019 07:46:04 +0000
Message-ID: <72455.rc341802443@nixpkgs.nixlore.dev>
In-Reply-To: <72455.rc341787414@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.rc341787414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341802443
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

I think this is ```BSD License 2```, the third one mentions advertising materials or am I wrong?

https://en.wikipedia.org/wiki/BSD_licenses#3-clause_license_(%22BSD_License_2.0%22,_%22Revised_BSD_License%22,_%22New_BSD_License%22,_or_%22Modified_BSD_License%22)

IANAL, please advise if you can.
