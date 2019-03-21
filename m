From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Thu, 21 Mar 2019 18:01:55 +0000
Message-ID: <58064.rc267888740@nixpkgs.nixlore.dev>
In-Reply-To: <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r267888740
X-GitHub-Login: worldofpeace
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

Would be nice if this project had a proper Makefile, etc.

Looks like people had to do some interesting things to package the variants.
https://copr-dist-git.fedorainfracloud.org/cgit/tcg/themes/la-capitaine-icon-theme.git/tree/la-capitaine-icon-theme.spec#n69
