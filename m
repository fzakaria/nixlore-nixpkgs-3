From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Thu, 19 Mar 2020 06:31:49 +0000
Message-ID: <82892.rc394814828@nixpkgs.nixlore.dev>
In-Reply-To: <82892.patch.3ab201fada20@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev> <82892.patch.3ab201fada20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#discussion_r394814828
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mir_eval/default.nix b/pkgs/development/python-modules/mir_eval/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b656eed19311fb8d73a7fa85e9dbc613cca255ff2342fbd3ebcedfec4ef73c5e";
> +  };
> +
> +  buildInputs = [ numpy scipy future six ];

doubt this is correct?
