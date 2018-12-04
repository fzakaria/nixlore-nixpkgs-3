From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:11:06 +0000
Message-ID: <50328.rc238777215@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238777215
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  checkInputs = [ nose pytest ];
> +
> +  meta = with lib; {
> +    homepage = https://flexmock.readthedocs.io/en/latest/;
> +    description = "flexmock is a testing library for Python.";
> +    longDescription = ''

This description isn't long so we don't need it.
