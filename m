From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezxmlm: init at 1.0.2
Date: Fri, 05 Oct 2018 17:00:48 +0000
Message-ID: <47904.rc223075839@nixpkgs.nixlore.dev>
In-Reply-To: <47904.patch.88395b2a6fff@nixpkgs.nixlore.dev>
References: <47904@nixpkgs.nixlore.dev> <47904.patch.88395b2a6fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47904#discussion_r223075839
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezxmlm/default.nix b/pkgs/development/ocaml-modules/ezxmlm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  name = "ocaml${ocaml.version}-ezxmlm-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "avsm";
> +    repo = "ezxmlm";
> +    rev = "v${version}";
> +    sha256 = "1dgr61f0hymywikn67inq908x5adrzl3fjx3v14l9k46x7kkacl9";
> +  };

Maybe the release artifact (https://github.com/avsm/ezxmlm/releases/download/v1.0.2/ezxmlm-1.0.2.tbz) is a better source.
