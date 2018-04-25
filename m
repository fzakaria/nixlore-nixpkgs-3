From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add new fonts
Date: Wed, 25 Apr 2018 13:23:02 +0000
Message-ID: <39477.rc184055932@nixpkgs.nixlore.dev>
In-Reply-To: <39477.rc184033227@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev> <39477.rc184033227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477#discussion_r184055932
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sarasa-gothic/default.nix b/pkgs/data/fonts/sarasa-gothic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "18ycw57k7yhrbb8njzhzk6x32xnjal61wr48qxkqy4lh9zfy0p22";
> +  };
> +
> +  nativeBuildInputs = [ p7zip ];
> +
> +  unpackPhase = ''
> +    7z x $package
> +  '';

Sorry, that seems more involved, and I currently don't have time for that. I may look into this later.
