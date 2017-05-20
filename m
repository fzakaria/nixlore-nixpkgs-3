From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] metar: init at 20161013.1
Date: Sat, 20 May 2017 09:27:11 +0000
Message-ID: <25873.rc117606018@nixpkgs.nixlore.dev>
In-Reply-To: <25873@nixpkgs.nixlore.dev>
References: <25873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25873#discussion_r117606018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metar/default.nix b/pkgs/applications/misc/metar/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "20e9ca69faea330f6c2493b6829131c24cb55147";
> +    sha256 = "1fgrlnpasqf1ihh9y6zy6mzzybqx0lxvh7gmv03rjdb55dr42dxj";
> +  };
> +
> +  buildInputs = [ curl ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/keesL/metar;

Do you want to maintain this package?
