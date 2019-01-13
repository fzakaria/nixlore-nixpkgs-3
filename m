From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: cssutils -> css-parser
Date: Sun, 13 Jan 2019 12:12:18 +0000
Message-ID: <53865.rc247344048@nixpkgs.nixlore.dev>
In-Reply-To: <53865.rc247342513@nixpkgs.nixlore.dev>
References: <53865@nixpkgs.nixlore.dev> <53865.rc247342513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53865#discussion_r247344048
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.0.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c7ab355512ae51334ba6791a7e4d553f87bef17ba2026f1cc9bf3b17a7779d44";
> +  };
> +
> +  buildInputs = [ mock ];

Looks like any dependency on it has been removed. Sorry for that, should've done the due diligence.
