From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Thu, 11 Apr 2019 11:16:56 +0000
Message-ID: <58960.rc274373713@nixpkgs.nixlore.dev>
In-Reply-To: <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r274373713
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs =
> +    [ autoreconfHook
> +      gzip
> +    ];
> +  
> +  meta = with stdenv.lib;
> +    { description = "Bookmarks for the command line";
> +      homepage    = "https://github.com/fasseg/crumbs";

Quoting not required.
