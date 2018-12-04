From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:29:17 +0000
Message-ID: <50328.rc238783627@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.f0bd0fc0949c@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.f0bd0fc0949c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238783627
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  buildInputs = [ markdown ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/zopieux/py-gfm;
> +    description = "GitHub-Flavored Markdown as an extension to the Python Markdown library.";
> +    longDescription = ''

You can have the long description if you want, but it's just a second sentence.
