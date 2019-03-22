From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Fri, 22 Mar 2019 11:23:14 +0000
Message-ID: <58064.rc268128964@nixpkgs.nixlore.dev>
In-Reply-To: <58064.rc267888740@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.rc267888740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r268128964
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "keeferrourke";
> +    repo = "la-capitaine-icon-theme";
> +    rev = "v${version}";
> +    sha256 = "0cm2scrcg5h45y56h822ywyvfzns1x4wf3gqq96cwb22dc7ny1g9";
> +  };
> +
> +  postPatch = ''
> +    rm configure

Is it Ok?
https://github.com/LinArcX/la-capitaine-icon-theme/tree/add-meson
If yes i can PR them to merge this and then polish __default.nix__ like [moka](https://github.com/NixOS/nixpkgs/blob/d7c0d9a7f83b7f80e08888c040ea8a2ab7ca5f71/pkgs/data/icons/moka-icon-theme/default.nix).
