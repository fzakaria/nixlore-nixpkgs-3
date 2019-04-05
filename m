From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Fri, 05 Apr 2019 09:09:41 +0000
Message-ID: <58960.rc272503691@nixpkgs.nixlore.dev>
In-Reply-To: <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r272503691
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      gzip
> +      ruby
> +    ];
> +  
> +  meta = with stdenv.lib;
> +    { description = "Bookmarks for the command line";
> +      homepage    = "https://github.com/fasseg/crumbs";
> +      license     = stdenv.lib.licenses.wtfpl;

```suggestion
      license     = licenses.wtfpl;
```
(nitpick)
