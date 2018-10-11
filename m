From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 12:56:02 +0000
Message-ID: <48180.rc224436087@nixpkgs.nixlore.dev>
In-Reply-To: <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224436087
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> +    (keystone // { dep_name = "keystone"; })
> +    (libdwarf // { dep_name = "libdwarf"; })
> +    (llvm // { dep_name = "llvm"; })
> +    (pelib // { dep_name = "pelib"; })
> +    (rapidjson // { dep_name = "rapidjson"; })
> +    (tinyxml2 // { dep_name = "tinyxml2"; })
> +    (yaracpp // { dep_name = "yaracpp"; })
> +    (yaramod // { dep_name = "yaramod"; })

Can this be simplified/generated instead? Not a big deal but might make things easier when updating.
