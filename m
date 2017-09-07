From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scitools: init at 0.9.0
Date: Thu, 07 Sep 2017 07:16:28 +0000
Message-ID: <29059.rc137463063@nixpkgs.nixlore.dev>
In-Reply-To: <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev> <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059#discussion_r137463063
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hplgit";
> +    repo = "scitools";
> +    rev = "${name}";
> +    sha256 = "07yxbc7spr7vy72lg3czv4r4q2f0wq17vszlnsfmsb2ix8jajp4d";
> +  };
> +
> +  buildInputs = [ matplotlib ];

also propagated
