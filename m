From: "tw-360vier" <tw-360vier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 15:30:54 +0000
Message-ID: <36228.rc172224550@nixpkgs.nixlore.dev>
In-Reply-To: <36228.rc171951412@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.rc171951412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172224550
X-GitHub-Login: tw-360vier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,22 +1,36 @@
> [...]
> +      };
> +    }))
> +  ] ++ [ gettext ];
>  
> -  src = fetchurl {
> -    url = "mirror://pypi/L/LinkChecker/${name}.tar.gz";
> -    sha256 = "0v8pavf0bx33xnz1kwflv0r7lxxwj7vg3syxhy2wzza0wh6sc2pf";
> +  # the original repository is abandoned, development is now happening here:

meta.homepage is updated.
i think i worked out all the kinks now :)
