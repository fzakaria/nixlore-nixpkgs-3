From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celf: init at 2013-07-25
Date: Mon, 28 May 2018 18:44:18 +0000
Message-ID: <41141.rc191258166@nixpkgs.nixlore.dev>
In-Reply-To: <41141.patch.9c069ffb181c@nixpkgs.nixlore.dev>
References: <41141@nixpkgs.nixlore.dev> <41141.patch.9c069ffb181c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41141#discussion_r191258166
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/celf/default.nix b/pkgs/applications/science/logic/celf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "clf";
> +    repo   = pname;
> +    rev    = "d61d95900ab316468ae850fa34a2fe9488bc5b59";
> +    sha256 = "0slrwcxglp0sdbp6wr65cdkl5wcap2i0fqxbwqfi1q3cpb6ph6hq";
> +  };
> +
> +  nativeBuildInputs = [ ];

This line can be omitted.
