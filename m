From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Sat, 02 Nov 2019 00:07:39 +0000
Message-ID: <72455.rc341787414@nixpkgs.nixlore.dev>
In-Reply-To: <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341787414
X-GitHub-Login: vyp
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

```suggestion
    license = licenses.bsd3;
```

https://trac.edgewall.org/browser/tags/trac-1.4/COPYING
