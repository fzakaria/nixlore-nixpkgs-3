From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Wed, 18 Mar 2020 23:23:20 +0000
Message-ID: <82892.rc394694369@nixpkgs.nixlore.dev>
In-Reply-To: <82892.patch.0e7e15ccf28e@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev> <82892.patch.0e7e15ccf28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#discussion_r394694369
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/music21/default.nix b/pkgs/development/python-modules/music21/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A Toolkit for Computer-Aided Musical Analysis.";
> +    homepage = "https://github.com/cuthbertLab/music21";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ jmorag ];
> +  };
> +

```suggestion
```
