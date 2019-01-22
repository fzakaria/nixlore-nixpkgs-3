From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 01:30:11 +0000
Message-ID: <54425.rc249616639@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249595744@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249595744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249616639
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cairosvg
> +    html5lib
> +    tinycss2
> +    cairocffi
> +    cssselect2
> +  ];
> +
> +  # OSError: cannot load library 'libgobject-2.0.so.0': libgobject-2.0.so.0: cannot open shared object file: No such file or directory

I had to delete some failing tests while manually setting `LD_LIBRARY_PATH`.
