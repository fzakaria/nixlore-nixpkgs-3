From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Tue, 10 Sep 2019 11:54:32 +0000
Message-ID: <67243.rc322698600@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc317353600@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc317353600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r322698600
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Netflix";
> +    repo = "dynomite";
> +    rev = "67166e3cdc194caa16843c613d2bd9a0e86e86d3";
> +    sha256 = "1lk6hrkad4zpfjvmn5hskzfr748zp7ccwqbhy46skw5hvsy2fa68";
> +  };
> +
> +  buildInputs = [ autoreconfHook git libressl ];

the configure file of dynomite uses git
