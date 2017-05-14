From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Sun, 14 May 2017 08:08:09 +0000
Message-ID: <25744.rc116374847@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.11e35d62becf@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.11e35d62becf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116374847
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff-match-patch/default.nix b/pkgs/development/python-modules/diff-match-patch/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  name = "${pname}-${version}";
> +  version = "20121119";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0k1f3v8nbidcmmrk65m7h8v41jqi37653za9fcs96y7jzc8mdflx";
> +  };
> +

are tests run? Or does it say that zero tests are found?
